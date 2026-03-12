#!/usr/bin/env bash
# Build the desi-admin panel and deploy to Firebase Hosting.
# After this, use the admin at the URL shown (no local dev server needed).
#
# Usage: from project root:   ./tools/deploy-admin.sh
# Or set admin source:       ADMIN_SOURCE=/path/to/desi-admin ./tools/deploy-admin.sh

set -e
ADMIN_SOURCE="${ADMIN_SOURCE:-$HOME/Downloads/desi-admin}"
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ADMIN_DIST="$PROJECT_ROOT/admin-dist"

echo "Admin source: $ADMIN_SOURCE"
echo "Project root: $PROJECT_ROOT"

if [[ ! -d "$ADMIN_SOURCE" ]]; then
  echo "Error: Admin folder not found at $ADMIN_SOURCE"
  echo "Set ADMIN_SOURCE to your desi-admin path, or put the admin app at ~/Downloads/desi-admin"
  exit 1
fi

echo "Building admin panel..."
(cd "$ADMIN_SOURCE" && npm run build)

echo "Copying build to admin-dist..."
rm -rf "$ADMIN_DIST"
mkdir -p "$ADMIN_DIST"
cp -R "$ADMIN_SOURCE/dist"/* "$ADMIN_DIST/"

echo "Deploying to Firebase Hosting..."
(cd "$PROJECT_ROOT" && firebase deploy --only hosting)

echo ""
echo "Done. Use the admin panel at the URL above (e.g. https://desidictionary-jxj2tw.web.app)"
echo "No code or local server required — just open that URL in your browser."
