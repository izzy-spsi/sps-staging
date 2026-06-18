#!/bin/bash
# Sync domokuncafe-website staging branch → sps-staging/public/
# Run this after making changes to domokuncafe-website develop branch

WEBSITE_DIR="$HOME/Documents/domokuncafe-website"
STAGING_DIR="$HOME/Documents/sps-staging/public"

echo "🔄 Syncing domokuncafe-website staging → sps-staging..."

# Ensure we're on staging branch
cd "$WEBSITE_DIR"
git checkout staging 2>/dev/null
git pull origin staging 2>/dev/null

# Copy index.html as domokuncafe-staging.html
cp "$WEBSITE_DIR/index.html" "$STAGING_DIR/domokuncafe-staging.html"
echo "✅ Copied index.html → public/domokuncafe-staging.html"

echo "Done. Staging server will serve the updated file immediately (no restart needed)."
