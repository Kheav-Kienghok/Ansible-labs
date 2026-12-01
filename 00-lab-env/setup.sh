#!/usr/bin/env bash
# Generates the SSH key (once), builds and starts the 3 lab nodes.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p keys
[ -f keys/id_ed25519 ] || ssh-keygen -t ed25519 -N "" -f keys/id_ed25519 -C ansible-lab
chmod 600 keys/id_ed25519
docker compose up -d --build
echo "Nodes up. Next: cd ../01-inventory && ansible all -m ping"
