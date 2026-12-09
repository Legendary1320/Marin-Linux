#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

sudo mkdir -p /var/lib/noctalia-greeter

sudo cp config/noctalia-greeter/greeter.toml /var/lib/noctalia-greeter/
sudo cp config/noctalia-greeter/sync.toml /var/lib/noctalia-greeter/
sudo cp config/noctalia-greeter/1400582.png /var/lib/noctalia-greeter/

sudo chown -R greeter:greeter /var/lib/noctalia-greeter

sudo install -Dm644 "$REPO_DIR/config/greetd/config.toml" /etc/greetd/config.toml
sudo systemctl enable greetd

echo "Marin Linux: Greeter configurado."
