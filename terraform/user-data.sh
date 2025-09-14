#!/bin/bash

set -euxo pipefail

export DEBIAN_FRONTEND=noninteractive

# Update and install base dependencies
apt-get update
apt-get install -y --no-install-recommends \
  ca-certificates \
  curl \
  gnupg \
  lsb-release \
  apt-transport-https \
  awscli \
  jq \
  git \
  certbot

# Install Docker Engine + Compose v2 from Docker apt repo
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo $VERSION_CODENAME) stable" > /etc/apt/sources.list.d/docker.list
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Add ubuntu user to docker group after installation
usermod -aG docker ubuntu

# Install gh cli
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | tee /etc/apt/sources.list.d/github-cli.list > /dev/null
apt-get update
apt-get install gh -y

# Ensure Docker daemon is running and enabled
systemctl enable --now docker

# Set environment variables
echo "TELEBIRR_SECRETS=${telebirr_secrets}" >> /etc/environment
echo "AWS_REGION=${aws_region}" >> /etc/environment
source /etc/environment

# Get GitHub App credentials from Secrets Manager
APP_ID=$(aws secretsmanager get-secret-value --secret-id ${github_app_id_secret_name} --region ${aws_region} | jq -r .SecretString)
PRIVATE_KEY=$(aws secretsmanager get-secret-value --secret-id ${github_app_private_key_secret_name} --region ${aws_region} | jq -r .SecretString)

# Helper: base64url without external dependency
b64url() {
  base64 -w 0 | tr '+/' '-_' | tr -d '='
}

# Generate JWT
NOW=$(date +%s)
IAT=$(($NOW - 60))
EXP=$(($NOW + 600))
HEADER=$(printf '{"alg":"RS256","typ":"JWT"}' | b64url)
PAYLOAD=$(printf '{"iat":%s,"exp":%s,"iss":"%s"}' "$IAT" "$EXP" "$APP_ID" | b64url)

# Write private key to a temporary file for openssl
echo "$PRIVATE_KEY" > /tmp/private_key.pem
SIGNATURE=$(printf "%s" "$HEADER.$PAYLOAD" | openssl dgst -sha256 -sign /tmp/private_key.pem -binary | base64 -w 0 | tr -d '=' | tr '+' '-' | tr '/' '_')
rm /tmp/private_key.pem

JWT="$HEADER.$PAYLOAD.$SIGNATURE"

# Get installation ID
INSTALLATION_ID=$(curl -s -X GET -H "Authorization: Bearer $JWT" -H "Accept: application/vnd.github.v3+json" https://api.github.com/app/installations | jq -r ' .[0].id')

# Get installation token
INSTALLATION_TOKEN=$(curl -s -X POST -H "Authorization: Bearer $JWT" -H "Accept: application/vnd.github.v3+json" https://api.github.com/app/installations/$INSTALLATION_ID/access_tokens | jq -r ' .token')

# Clone the repository
cd /home/ubuntu
git clone https://x-access-token:$INSTALLATION_TOKEN@github.com/${git_repository_url} app

cd app

# Remove env_file from docker-compose.yml
sed -i '/env_file:/d' docker-compose.yml
sed -i '/  - .env/d' docker-compose.yml

# Wait until DNS for the domain resolves to this instance's public IP
INSTANCE_IP=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4 || true)
echo "Instance public IP: $INSTANCE_IP"
echo "Waiting for ${domain_name} to resolve to $INSTANCE_IP..."
ATTEMPTS=0
until [ $ATTEMPTS -ge 60 ]; do
  RESOLVED_IP=$(getent hosts ${domain_name} | awk '{print $1}' | head -n1 || true)
  echo "Resolved ${domain_name} -> $RESOLVED_IP"
  if [ -n "$RESOLVED_IP" ] && [ "$RESOLVED_IP" = "$INSTANCE_IP" ]; then
    echo "DNS is pointing correctly."
    break
  fi
  ATTEMPTS=$((ATTEMPTS+1))
  sleep 10
done

# Obtain SSL certificate using TLS-ALPN-01 on port 443 (port 80 not required)
certbot certonly --standalone \
  --preferred-challenges tls-alpn-01 \
  -d ${domain_name} \
  --non-interactive --agree-tos -m todd@wetruck.ai

# Create a docker-compose override file
cat <<EOF > docker-compose.override.yml
version: '3'
services:
  app:
    environment:
      - TELEBIRR_SECRETS=${telebirr_secrets}
      - AWS_REGION=${aws_region}
    ports:
      - "443:8000"
    volumes:
      - /etc/letsencrypt:/etc/letsencrypt
    command: >
      sh -c "
        ln -s /etc/letsencrypt/live/${domain_name}/fullchain.pem /app/fullchain.pem && 
        ln -s /etc/letsencrypt/live/${domain_name}/privkey.pem /app/privkey.pem && 
        uvicorn telebirr_client.main:app --host 0.0.0.0 --port 8000 --ssl-keyfile /app/privkey.pem --ssl-certfile /app/fullchain.pem
      "
EOF

# Run the app with Docker Compose v2
docker compose up -d
