#!/usr/bin/env bash
# Uso: ./install.sh GUI_Turbo_Assembler_v5_1.msi
set -euo pipefail
msi="${1:?Indica la ruta del .msi}"
[ -f "$msi" ] || { echo "No existe el archivo: $msi"; exit 1; }
here="$(dirname "$(realpath "$0")")"
sudo pacman -S --needed msitools python tk
command -v dosbox >/dev/null || command -v dosbox-staging >/dev/null || paru -S dosbox-staging-bin
home="$HOME/.local/share/gtasm"
mkdir -p "$home/tools" "$HOME/.local/bin" "$HOME/.local/share/applications"
msiextract -C "$home/tools" "$msi" >/dev/null
find "$home/tools" -iname TASM.EXE | grep -q . || { echo "Fallo al extraer $msi"; exit 1; }
install -m755 "$here/gtasm" "$HOME/.local/bin/gtasm"
cat > "$HOME/.local/share/applications/gtasm.desktop" <<D
[Desktop Entry]
Type=Application
Name=GUI Turbo Assembler (Linux)
Exec=$HOME/.local/bin/gtasm %f
Categories=Development;
MimeType=text/x-asm;
D
echo "Listo. Ejecuta: ~/.local/bin/gtasm   (para 32 bits instala también wine)"
