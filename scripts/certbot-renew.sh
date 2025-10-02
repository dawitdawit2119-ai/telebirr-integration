#!/usr/bin/env bash
set -euo pipefail

# Run certbot renew and reload nginx if needed.
# Reads DOMAIN_NAME, HZ_ID, CERTBOT_AWS_ROLE_ARN from /etc/environment if present.

if [[ -f /etc/environment ]]; then
  # shellcheck disable=SC1091
  source /etc/environment || true
fi

CERT_NAME_ARG=()
if [[ -n "${DOMAIN_NAME:-}" ]]; then
  CERT_NAME_ARG=(--cert-name "$DOMAIN_NAME")
fi

sudo CERTBOT_AWS_ROLE_ARN="${CERTBOT_AWS_ROLE_ARN:-}" HZ_ID="${HZ_ID:-}" \
  certbot renew "${CERT_NAME_ARG[@]}" \
  --manual-auth-hook "bash /home/ubuntu/app/scripts/certbot-auth.sh" \
  --manual-cleanup-hook "bash /home/ubuntu/app/scripts/certbot-cleanup.sh" \
  --quiet --deploy-hook "docker compose -f /home/ubuntu/app/docker-compose.yml exec -T nginx nginx -s reload"

echo "[certbot] Renew run complete."
