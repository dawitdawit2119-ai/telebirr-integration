#!/usr/bin/env bash
set -euo pipefail

# Issue/renew a certificate for $DOMAIN_NAME using DNS-01 hooks.
# Reads DOMAIN_NAME, HZ_ID, CERTBOT_AWS_ROLE_ARN from /etc/environment if present.

if [[ -f /etc/environment ]]; then
  # shellcheck disable=SC1091
  source /etc/environment || true
fi

: "${DOMAIN_NAME:?DOMAIN_NAME not set. Export it or add to /etc/environment}"

AUTH_HOOK="/home/ubuntu/app/scripts/certbot-auth.sh"
CLEANUP_HOOK="/home/ubuntu/app/scripts/certbot-cleanup.sh"

echo "[certbot] Issuing/renewing cert for $DOMAIN_NAME via DNS-01…"
sudo CERTBOT_AWS_ROLE_ARN="${CERTBOT_AWS_ROLE_ARN:-}" HZ_ID="${HZ_ID:-}" \
  certbot certonly \
  --manual --preferred-challenges dns \
  --manual-auth-hook "bash $AUTH_HOOK" \
  --manual-cleanup-hook "bash $CLEANUP_HOOK" \
  -d "$DOMAIN_NAME" \
  --agree-tos -m todd@wetruck.ai --no-eff-email \
  --manual-public-ip-logging-ok --non-interactive "$@"

echo "[certbot] Done. Certs should be under /etc/letsencrypt/live/$DOMAIN_NAME/"
echo "[certbot] Reloading nginx if running…"
docker compose -f /home/ubuntu/app/docker-compose.yml exec -T nginx nginx -s reload || true
