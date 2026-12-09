mapfile -t PACKAGES < <(
    grep -Ev '^[[:space:]]*(#|$)' "$PACKAGE_FILE"
)

if [[ ${#PACKAGES[@]} -eq 0 ]]; then
    echo "No hay paquetes para instalar."
    exit 0
fi

sudo pacman -S --needed "${PACKAGES[@]}"

echo "Paquetes oficiales instalados correctamente."
