#!/usr/bin/env bash
set -euo pipefail

# Certbot manual-auth-hook for DNS-01 with Route53.
# Requires AWS CLI and permission to change the target hosted zone.
#
# Inputs (env):
#   CERTBOT_DOMAIN        – domain being validated (provided by certbot)
#   CERTBOT_VALIDATION    – TXT value to set (provided by certbot)
#   HZ_ID                 – Hosted Zone ID (optional; if absent, script will try to discover)
#   CERTBOT_AWS_ROLE_ARN  – Role ARN to assume for cross-account changes (optional)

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

discover_zone_id() {
  # Walk up the domain labels to find the closest matching hosted zone
  local d="$1"
  while [[ "$d" == *.* ]]; do
    # Route53 API expects trailing dot in zone name comparisons
    local name_json
    name_json=$(aws route53 list-hosted-zones-by-name --dns-name "$d" --max-items 1)
    local zone_name
    zone_name=$(printf '%s' "$name_json" | jq -r .HostedZones[0].Name)
    local zone_id
    zone_id=$(printf '%s' "$name_json" | jq -r .HostedZones[0].Id | sed 's#.*/##')
    if [[ "$zone_name" == "$d." && -n "$zone_id" && "$zone_id" != "null" ]]; then
      echo "$zone_id"
      return 0
    fi
    d=${d#*.}
  done
  return 1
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
  ZONE_ID=$(discover_zone_id "$DOMAIN") || { echo "Unable to discover Hosted Zone for $DOMAIN" >&2; exit 1; }
fi

RECORD_NAME="_acme-challenge.${DOMAIN}."

CHANGE=$(jq -n --arg name "$RECORD_NAME" --arg val "$VALIDATION" '{
  Comment: "certbot dns-01 auth",
  Changes: [
    { Action: "UPSERT",
      ResourceRecordSet: {
        Name: $name,
        Type: "TXT",
        TTL: 60,
        ResourceRecords: [ { Value: ("\"" + $val + "\"") } ]
      }
    }
  ]
}')

CHANGE_ID=$(aws route53 change-resource-record-sets \
  --hosted-zone-id "$ZONE_ID" \
  --change-batch "$CHANGE" | jq -r .ChangeInfo.Id)

# Wait until INSYNC
for i in {1..30}; do
  STATUS=$(aws route53 get-change --id "$CHANGE_ID" | jq -r .ChangeInfo.Status)
  [[ "$STATUS" == "INSYNC" ]] && exit 0
  sleep 2
done

echo "Warning: DNS change not INSYNC yet; continuing anyway" >&2
exit 0
