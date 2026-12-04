#!/bin/sh
# Publishes the site on Vercel. Pushing to GitHub does NOT deploy (vercel.json: git.deploymentEnabled=false);
# only this deploy hook does. The hook URL is secret: keep it in ~/Desktop/carskip/.heist-heat-site-deploy-hook
# (or set VERCEL_DEPLOY_HOOK) and never commit it. Push your changes first: the hook deploys the latest main.
HOOK="${VERCEL_DEPLOY_HOOK:-$(cat "$(dirname "$0")/../.heist-heat-site-deploy-hook" 2>/dev/null)}"
[ -n "$HOOK" ] || { echo "No deploy hook URL found." >&2; exit 1; }
curl -fsS -X POST "$HOOK" && echo
