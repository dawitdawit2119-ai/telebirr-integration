#!/usr/bin/env bash
set -euo pipefail

# Certbot manual-cleanup-hook for DNS-01 with Route53.

assume_role() {
  local role_arn=$1
  local json
  local args=(--role-arn "$role_arn" --role-session-name certbot-dns01 --duration-seconds 900)
  if [[ -n "${CERTBOT_AWS_EXTERNAL_ID:-}" ]]; then
    args+=(--external-id "$CERTBOT_AWS_EXTERNAL_ID")
  fi
  json=$(aws sts assume-role "${args[@]}")
  export AWS_ACCESS_KEY_ID=$(printf '%s' "$json" | jq -r .Credentials.AccessKeyId)
  export AWS_SECRET_ACCESS_KEY=$(printf '%s' "$json" | jq -r .Credentials.SecretAccessKey)
  export AWS_SESSION_TOKEN=$(printf '%s' "$json" | jq -r .Credentials.SessionToken)
}

need_cmd() { command -v "$1" >/dev/null 2>&1 || { echo "Missing dependency: $1" >&2; exit 1; }; }
need_cmd aws
need_cmd jq

DOMAIN=${CERTBOT_DOMAIN:?CERTBOT_DOMAIN missing}
VALIDATION=${CERTBOT_VALIDATION:?CERTBOT_VALIDATION missing}

if [[ -n "${CERTBOT_AWS_ROLE_ARN:-}" ]]; then
  assume_role "$CERTBOT_AWS_ROLE_ARN"
fi

ZONE_ID=${HZ_ID:-}
if [[ -z "$ZONE_ID" ]]; then
  echo "HZ_ID not set for cleanup; skipping removal of TXT record" >&2
  exit 0
fi

RECORD_NAME="_acme-challenge.${DOMAIN}."

CHANGE=$(jq -n --arg name "$RECORD_NAME" --arg val "$VALIDATION" '{
  Comment: "certbot dns-01 cleanup",
  Changes: [
    { Action: "DELETE",
      ResourceRecordSet: {
        Name: $name,
        Type: "TXT",
        TTL: 60,
        ResourceRecords: [ { Value: ("\"" + $val + "\"") } ]
      }
    }
  ]
}')

aws route53 change-resource-record-sets \
  --hosted-zone-id "$ZONE_ID" \
  --change-batch "$CHANGE" >/dev/null 2>&1 || true

exit 0
