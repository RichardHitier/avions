#!/usr/bin/env bash
# Deploy avions on the VPS (https://avions.co-libri.org).
# Run by GitHub Actions over SSH after a push to main (.github/workflows/deploy.yml),
# or by hand on the VPS: ./deploy.sh
set -euo pipefail

cd "$(dirname "$0")"

echo "→ Fetching main"
git fetch --prune origin
git reset --hard origin/main      # the VPS clone mirrors main
echo "$(git describe --tags --always) · $(git log -1 --format=%cd --date=short)" > version.txt   # shown in the page footer

echo "→ Restarting the service"
sudo systemctl restart avions
sleep 2
systemctl is-active avions
curl -fsS -o /dev/null http://127.0.0.1:8093/

echo "✓ Deployed $(git log -1 --format='%h %s')"
