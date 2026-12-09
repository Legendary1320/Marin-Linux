#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ $EUID -eq 0 ]]; then
    echo "No ejecutes este script como root."
    exit 1
fi

# Instalar paru si todavía no está instalado

if ! command -v paru > /dev/null 2>&1; then
    TMP_DIR="$(mktemp -d)"
    trap 'rm -rf "$TMP_DIR"' EXIT

    git clone https://aur.archlinux.org/paru.git "$TMP_DIR/paru"
    cd "$TMP_DIR/paru"
    makepkg -si
fi

# Instalar los paquetes AUR de Marin Linux
mapfile -t AUR_PACKAGES < <(grep -Ev '^[[:space]]*(#|$)' "$REPO_DIR/packages/aur.txt")

if [[ ${#AUR_PACKAGES[@]} -gt 0 ]]; then
    paru -S --needed "${AUR_PACKAGES[@]}"
fi

echo "Marin Linux: paquetes AUR instalados."
