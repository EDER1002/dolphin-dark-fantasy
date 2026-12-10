#!/usr/bin/env bash
set -Eeuo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
expected="$HOME/.local/share/dolphin-dark-fantasy-v0.1.2"
entry="$HOME/.local/share/applications/dolphin-dark-fantasy-v0.1.2.desktop"
[[ "$root" == "$expected" && -f "$root/.dfe-owned" && $(cat "$root/.dfe-owned") == dolphin-dark-fantasy-v0.1.2 ]] || { echo 'Ubicación o marcador inesperados; no se borra nada.' >&2; exit 1; }
if [[ -f "$entry" && ! -L "$entry" ]] && grep -Fxq "Exec=\"$root/run.sh\" %U" "$entry"; then rm -- "$entry"; fi
rm -rf -- "$root"
echo 'Tema eliminado. Dolphin original no ha sido reemplazado.'
