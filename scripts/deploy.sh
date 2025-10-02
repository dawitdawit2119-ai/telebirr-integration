#!/usr/bin/env bash

set -euo pipefail

# Simple deploy: ensure git can reach origin, refresh GitHub App token if needed,
# pull latest main, rebuild, and restart with Docker Compose.

BRANCH=${BRANCH:-main}
GITHUB_APP_ID_SECRET_NAME=${GITHUB_APP_ID_SECRET_NAME:-github-app-id}
GITHUB_APP_PRIVATE_KEY_SECRET_NAME=${GITHUB_APP_PRIVATE_KEY_SECRET_NAME:-github-app-private-key}

SCRIPT_DIR=$(cd -- "$(dirname -- "$0")" && pwd)
cd "$SCRIPT_DIR/.."

need_cmd() { command -v "$1" >/dev/null 2>&1 || { echo "Missing dependency: $1" >&2; exit 1; }; }
need_cmd git
need_cmd docker

parse_repo_slug() {
  local url
  url=$(git remote get-url origin)
  # strip credentials and schema, keep owner/repo(.git)
  url=${url#*@}             # remove leading user@
  url=${url#*://}           # remove scheme
  url=${url#*github.com[:/]} # remove up to github.com/ or github.com:
  url=${url%.git}
  echo "$url"
}

refresh_token_and_set_remote() {
  need_cmd aws; need_cmd jq; need_cmd curl; need_cmd openssl
  # Ensure AWS_REGION present; try to source /etc/environment for convenience
  if [[ -z "${AWS_REGION:-}" && -f /etc/environment ]]; then
    # shellcheck disable=SC1091
    source /etc/environment || true
  fi
  if [[ -z "${AWS_REGION:-}" ]]; then
    echo "AWS_REGION is not set. Export it or add to /etc/environment." >&2
    exit 1
  fi

  local app_id private_key header payload jwt now iat exp key_file signature repo_slug owner repo_name installation_id installation_token
  app_id=$(aws secretsmanager get-secret-value --secret-id "$GITHUB_APP_ID_SECRET_NAME" --region "$AWS_REGION" | jq -r .SecretString)
  private_key=$(aws secretsmanager get-secret-value --secret-id "$GITHUB_APP_PRIVATE_KEY_SECRET_NAME" --region "$AWS_REGION" | jq -r .SecretString)
  if [[ -z "$app_id" || -z "$private_key" ]]; then
    echo "Failed to read GitHub App secrets from Secrets Manager." >&2
    exit 1
  fi

  b64url() { base64 -w 0 | tr '+/' '-_' | tr -d '='; }
  now=$(date +%s); iat=$((now-60)); exp=$((now+600))
  header=$(printf '{"alg":"RS256","typ":"JWT"}' | b64url)
  payload=$(printf '{"iat":%s,"exp":%s,"iss":"%s"}' "$iat" "$exp" "$app_id" | b64url)
  key_file=$(mktemp); chmod 600 "$key_file"; printf '%s' "$private_key" > "$key_file"
  signature=$(printf '%s' "$header.$payload" | openssl dgst -sha256 -sign "$key_file" -binary | base64 -w 0 | tr -d '=' | tr '+/' '-_')
  rm -f "$key_file"
  jwt="$header.$payload.$signature"

  repo_slug=$(parse_repo_slug)
  owner=${repo_slug%%/*}
  repo_name=${repo_slug##*/}
  installation_id=$(curl -sS -H "Authorization: Bearer $jwt" -H "Accept: application/vnd.github.v3+json" "https://api.github.com/repos/$owner/$repo_name/installation" | jq -r '.id')
  if [[ -z "$installation_id" || "$installation_id" == null ]]; then
    echo "GitHub App is not installed on $repo_slug or not accessible." >&2
    exit 1
  fi
  installation_token=$(curl -sS -X POST -H "Authorization: Bearer $jwt" -H "Accept: application/vnd.github.v3+json" "https://api.github.com/app/installations/$installation_id/access_tokens" | jq -r '.token')
  if [[ -z "$installation_token" || "$installation_token" == null ]]; then
    echo "Failed to obtain installation token." >&2
    exit 1
  fi

  git remote set-url origin "https://x-access-token:$installation_token@github.com/$repo_slug.git"
}

echo "Checking access to origin…"
if ! git ls-remote --heads origin >/dev/null 2>&1; then
  echo "Origin not accessible. Refreshing GitHub App token…"
  refresh_token_and_set_remote
  # Retry once
  git ls-remote --heads origin >/dev/null 2>&1 || { echo "Still cannot access origin." >&2; exit 1; }
fi

echo "Pulling latest from origin/$BRANCH…"
git fetch origin
git reset --hard "origin/$BRANCH"

# Ensure certbot scripts remain executable for systemd hooks
chmod +x scripts/certbot-*.sh

echo "Rebuilding and restarting containers…"
docker compose up -d --build
docker compose ps

echo "Done. Use 'docker compose logs -f app' to tail logs."
