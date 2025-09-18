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
echo "AWS_DEFAULT_REGION=${aws_region}" >> /etc/environment
echo "CLOUDWATCH_LOG_GROUP=${cloudwatch_log_group}" >> /etc/environment
echo "CLOUDWATCH_LOG_STREAM=${cloudwatch_log_stream}" >> /etc/environment
echo "DOMAIN_NAME=${domain_name}" >> /etc/environment
echo "HZ_ID=${hosted_zone_id}" >> /etc/environment
echo "CERTBOT_AWS_ROLE_ARN=${route53_assume_role_arn}" >> /etc/environment
echo "CERTBOT_AWS_EXTERNAL_ID=${route53_external_id}" >> /etc/environment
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

# Clone the repository as the ubuntu user and ensure ownership
install -d -o ubuntu -g ubuntu /home/ubuntu
cd /home/ubuntu
sudo -u ubuntu -H git clone "https://x-access-token:$INSTALLATION_TOKEN@github.com/${git_repository_url}" app
sudo chown -R ubuntu:ubuntu /home/ubuntu/app

# Ensure shell helper scripts are executable for timers/hooks
find /home/ubuntu/app/scripts -type f -name '*.sh' -exec chmod +x {} +
