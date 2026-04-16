#!/usr/bin/env bash
set -euo pipefail

# ── Flags ───────────────────────────────────────────────────────────────────
FORCE=false
for arg in "$@"; do
  case "$arg" in
    -f|--force) FORCE=true ;;
  esac
done

# ── Resolve repo root & name ────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_NAME="$(basename "$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel 2>/dev/null || echo "$SCRIPT_DIR")")"

# ── Cross-platform sed -i ───────────────────────────────────────────────────
sedi() {
  if [[ "$OSTYPE" == darwin* ]]; then
    sed -i '' "$@"
  else
    sed -i "$@"
  fi
}

# ── Derived names ────────────────────────────────────────────────────────────
to_lower() { echo "$1" | tr '[:upper:]' '[:lower:]'; }

to_camel() {
  echo "$1" | awk -F'[-_]' '{
    for (i=1; i<=NF; i++) {
      if (i==1) printf "%s", $i
      else printf "%s%s", toupper(substr($i,1,1)), substr($i,2)
    }
    print ""
  }'
}

APP_NAME="$(to_camel "$REPO_NAME")"                     # camelCase
COMPOSE_PROJECT_NAME="$(to_lower "${REPO_NAME//-/}")"   # all lowercase, no hyphens
POSTGRES_DB="$(to_lower "${REPO_NAME//-/_}")_db"        # snake_case + _db
DOMAIN="${COMPOSE_PROJECT_NAME}.com"

# ── Docker image names ───────────────────────────────────────────────────────
GH_ORG="$(git -C "$SCRIPT_DIR" remote get-url origin 2>/dev/null | sed -E 's#.+[:/]([^/]+)/[^/]+(.git)?$#\1#' || echo "your-org")"
BACKEND_IMAGE="ghcr.io/${GH_ORG}/${REPO_NAME}-backend:latest"
WEB_IMAGE="ghcr.io/${GH_ORG}/${REPO_NAME}-web:latest"

# ── Create .env from template ────────────────────────────────────────────────
ENV_FILE="$SCRIPT_DIR/.env"
ENV_EXAMPLE="$SCRIPT_DIR/.env.example"

if [[ ! -f "$ENV_EXAMPLE" ]]; then
  echo "Error: .env.example not found in $SCRIPT_DIR" >&2
  exit 1
fi

# ── Helper: get value from a file by key ────────────────────────────────────
env_val() { grep -E "^${1}=" "$2" 2>/dev/null | cut -d= -f2- | sed 's/^"//;s/"$//'; }

# ── Preserve existing values that differ from .env.example defaults ─────────
# For each variable the script touches, keep the existing value if it was
# already customised (differs from the .env.example default). Otherwise
# compute a new value.
preserve_or() {
  local key="$1" new_val="$2"
  if [[ -f "$ENV_FILE" ]]; then
    local existing default
    existing="$(env_val "$key" "$ENV_FILE")"
    default="$(env_val "$key" "$ENV_EXAMPLE")"
    if [[ -n "$existing" && "$existing" != "$default" ]]; then
      echo "$existing"
      return
    fi
  fi
  echo "$new_val"
}

GEN_PASSWORD="$(set +o pipefail; LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 32; set -o pipefail)"
GEN_JWT_SECRET="$(set +o pipefail; LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 64; set -o pipefail)"

APP_NAME="$(preserve_or APP_NAME "$APP_NAME")"
COMPOSE_PROJECT_NAME="$(preserve_or COMPOSE_PROJECT_NAME "$COMPOSE_PROJECT_NAME")"
DOMAIN="$(preserve_or DOMAIN "$DOMAIN")"
POSTGRES_PASSWORD="$(preserve_or POSTGRES_PASSWORD "$GEN_PASSWORD")"
POSTGRES_DB="$(preserve_or POSTGRES_DB "$POSTGRES_DB")"
JWT_SECRET="$(preserve_or JWT_SECRET "$GEN_JWT_SECRET")"
RESEND_FROM_EMAIL="$(preserve_or RESEND_FROM_EMAIL "hi@${DOMAIN}")"
SSL_DOMAINS="$(preserve_or SSL_DOMAINS "${DOMAIN} www.${DOMAIN} api.${DOMAIN}")"
DATABASE_URL="$(preserve_or DATABASE_URL "postgresql://admin:${POSTGRES_PASSWORD}@localhost:5432/${POSTGRES_DB}")"
BACKEND_IMAGE="$(preserve_or BACKEND_IMAGE "$BACKEND_IMAGE")"
WEB_IMAGE="$(preserve_or WEB_IMAGE "$WEB_IMAGE")"

if [[ -f "$ENV_FILE" ]] && [[ "$FORCE" == false ]]; then
  read -rp ".env already exists. Overwrite? [y/N] " answer
  [[ "$(to_lower "$answer")" == "y" ]] || { echo "Aborted."; exit 0; }
fi

sed \
  -e "s|^APP_NAME=.*|APP_NAME=${APP_NAME}|" \
  -e "s|^COMPOSE_PROJECT_NAME=.*|COMPOSE_PROJECT_NAME=${COMPOSE_PROJECT_NAME}|" \
  -e "s|^DOMAIN=.*|DOMAIN=${DOMAIN}|" \
  -e "s|^POSTGRES_PASSWORD=.*|POSTGRES_PASSWORD=${POSTGRES_PASSWORD}|" \
  -e "s|^POSTGRES_DB=.*|POSTGRES_DB=${POSTGRES_DB}|" \
  -e "s|^DATABASE_URL=.*|DATABASE_URL=${DATABASE_URL}|" \
  -e "s|^JWT_SECRET=.*|JWT_SECRET=${JWT_SECRET}|" \
  -e "s|^RESEND_FROM_EMAIL=.*|RESEND_FROM_EMAIL=${RESEND_FROM_EMAIL}|" \
  -e "s|^SSL_DOMAINS=.*|SSL_DOMAINS=\"${SSL_DOMAINS}\"|" \
  -e "s|^BACKEND_IMAGE=.*|BACKEND_IMAGE=${BACKEND_IMAGE}|" \
  -e "s|^WEB_IMAGE=.*|WEB_IMAGE=${WEB_IMAGE}|" \
  "$ENV_EXAMPLE" > "$ENV_FILE"

# ── Update package.json name ─────────────────────────────────────────────────
PACKAGE_JSON="$SCRIPT_DIR/package.json"
if [[ -f "$PACKAGE_JSON" ]]; then
  sedi "s|\"name\": \".*\"|\"name\": \"${REPO_NAME}\"|" "$PACKAGE_JSON"
  echo "✔ package.json name updated to: ${REPO_NAME}"
fi

# ── Symlink backend .env → root .env ─────────────────────────────────────────
BACKEND_ENV="$SCRIPT_DIR/apps/backend/.env"
ln -sf "../../.env" "$BACKEND_ENV"

echo "✔ .env created with:"
echo "  APP_NAME             = $APP_NAME"
echo "  COMPOSE_PROJECT_NAME = $COMPOSE_PROJECT_NAME"
echo "  DOMAIN               = $DOMAIN"
echo "  POSTGRES_DB          = $POSTGRES_DB"
echo "  POSTGRES_PASSWORD    = (auto-generated, 32 chars)"
echo "  JWT_SECRET           = (auto-generated, 64 chars)"

# ── Push .env to ignition repo on GitHub ────────────────────────────────────
if command -v gh &> /dev/null && gh auth status &> /dev/null; then
  IGNITION_REPO="gitconnections/ignition"
  IGNITION_PATH="projects/${REPO_NAME}.env"

  ENCODED_CONTENT="$(base64 < "$ENV_FILE" | tr -d '\n')"

  # Get existing file SHA (needed for updates)
  EXISTING_SHA="$(gh api "repos/${IGNITION_REPO}/contents/${IGNITION_PATH}" --jq '.sha' 2>/dev/null || true)"

  JSON_PAYLOAD="$(jq -n \
    --arg message "update ${REPO_NAME}.env" \
    --arg content "$ENCODED_CONTENT" \
    --arg sha "$EXISTING_SHA" \
    'if $sha == "" then {message: $message, content: $content}
     else {message: $message, content: $content, sha: $sha} end'
  )"

  echo "$JSON_PAYLOAD" | gh api --method PUT "repos/${IGNITION_REPO}/contents/${IGNITION_PATH}" --input -
  echo "✔ .env pushed to ${IGNITION_REPO}/${IGNITION_PATH}"
else
  echo "⚠ gh CLI not available or not authenticated, skipping .env push to ignition"
fi
