#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$HOME/.config"

cp -a "$REPO_DIR/config/hypr" "$HOME/.config/"
cp -a "$REPO_DIR/config/waybar" "$HOME/.config/"
cp -a "$REPO_DIR/config/kitty" "$HOME/.config/"
cp -a "REPO_DIR/config/fastfetch" "$HOME/.config/"

echo "Marin Linux: configuraciones instaladas correctamente."
