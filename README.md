# gtasm

Editor para programar con Turbo Assembler (TASM) en Arch Linux / CachyOS.
Reemplazo no oficial de *GUI Turbo Assembler*; no está afiliado a su autor ni a Borland.

Este repositorio **no incluye** TASM ni el instalador original: necesitas tu propio `.msi`.

## Instalación

```sh
https://github.com/Mrl1nux/TurboAssemblerGUI-for-Arch
cd gtasm
bash install.sh /ruta/GUI_Turbo_Assembler_v5_1.msi
~/.local/bin/gtasm
```

El instalador usa `pacman` y, si falta DOSBox, `paru`. Para 32 bits instala además `wine`.

## Uso

```sh
~/.local/bin/gtasm programa.asm         # editor
~/.local/bin/gtasm build programa.asm   # compilar
~/.local/bin/gtasm run programa.asm     # compilar y ejecutar
~/.local/bin/gtasm debug programa.asm   # Turbo Debugger
```

Atajos: F7 compilar, F9 ejecutar, F8 depurar.

## Estado

Probado en Ubuntu: compilar 16 bits y abrir la ventana.
Sin probar: instalador en Arch, depurar, 32 bits y cada menú.
Faltan: plegado de código, vista previa de impresión, arrastrar y soltar, idiomas e instancia única.

## Alternativa: el programa original con Wine (la verdad esta mejor esta)

```sh
sudo pacman -S --needed msitools wine winetricks
msiextract -C turbo GUI_Turbo_Assembler_v5_1.msi
export WINEPREFIX="$HOME/.wine-tasm"   # en fish: set -x WINEPREFIX $HOME/.wine-tasm
winetricks -q dotnet48
wine "turbo/GUI Turbo Assembler.exe"
```
