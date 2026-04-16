#!/bin/bash
set -euo pipefail

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
#   Remote Deploy Script
#   Copied to droplet by setup-github.sh
#   Called by GitHub Actions CI/CD
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

IMAGE_BACKEND="${1:?Usage: deploy.sh <backend-image> <web-image> <gh-token> <gh-actor>}"
IMAGE_WEB="${2:?}"
GH_TOKEN="${3:?}"
GH_ACTOR="${4:?}"

DEPLOY_DIR="${DEPLOY_DIR:?DEPLOY_DIR not set}"
cd "$DEPLOY_DIR"

# Remove dev override if present
rm -f docker-compose.override.yml

# Load environment variables
if [ -f .env ]; then
  set -a
  source .env
  set +a
fi

# Override image vars with the exact images from CI
export BACKEND_IMAGE="$IMAGE_BACKEND"
export WEB_IMAGE="$IMAGE_WEB"

echo "==> Logging into GHCR..."
echo "$GH_TOKEN" | docker login ghcr.io -u "$GH_ACTOR" --password-stdin

echo "==> Pulling new images..."
docker compose pull backend web

echo "==> Running database migrations..."
if [ -n "${POSTGRES_USER:-}" ] && [ -n "${POSTGRES_PASSWORD:-}" ] && [ -n "${POSTGRES_DB:-}" ]; then
  DATABASE_URL="postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@postgres:5432/${POSTGRES_DB}?schema=public"
  docker compose run --rm \
    -e DATABASE_URL="$DATABASE_URL" \
    backend sh -c "apps/backend/node_modules/.bin/prisma migrate deploy --schema=apps/backend/prisma/schema.prisma"
fi

echo "==> Restarting services..."
docker compose up -d --no-build --remove-orphans

echo "==> Cleanup old images..."
docker image prune -f

echo "==> Deploy complete!"
