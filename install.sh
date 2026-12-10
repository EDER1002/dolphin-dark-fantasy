#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
[[ $EUID != 0 ]] || { echo 'No ejecutes el instalador con sudo.' >&2; exit 1; }
src=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
base="$HOME/.local/share"
dest="$base/dolphin-dark-fantasy-v0.1.2"
entry="$base/applications/dolphin-dark-fantasy-v0.1.2.desktop"
for cmd in cmake c++ dolphin ctest python3; do command -v "$cmd" >/dev/null || { echo "Falta: $cmd" >&2; exit 1; }; done
for p in "$dest" "$entry"; do [[ ! -e "$p" && ! -L "$p" ]] || { echo "Ya existe: $p. No se sobrescribirá." >&2; exit 1; }; done
mkdir -p -- "$base" "$base/applications"
stage=$(mktemp -d "$base/.dfe-stage.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
cmake -S "$src" -B "$stage/build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$stage/build" --parallel 2
ctest --test-dir "$stage/build" --output-on-failure
mkdir -p -- "$stage/install/plugins"
cp -a -- "$src/assets" "$stage/install/"
cp -a -- "$stage/build/plugins/styles" "$stage/install/plugins/"
cp -- "$src/run.sh" "$src/uninstall.sh" "$src/README.md" "$stage/install/"
python3 - "$stage/install" "$dest" "$stage/entry" <<'PY'
import pathlib, sys
stage, dest, entry = map(pathlib.Path, sys.argv[1:])
# Avoid desktop-entry and QSS syntax injection in exotic home paths.
if any(c in str(dest) for c in ('\n','\r','"','\\','%','`','$')):
    raise SystemExit('Ruta HOME no compatible con este instalador.')
assets = dest / 'assets'
qss=(stage/'assets/theme.qss.in').read_text().replace('@ASSETS@',str(assets))
(stage/'assets/theme.qss').write_text(qss)
entry.write_text('[Desktop Entry]\nType=Application\nName=Dolphin Dark Fantasy\nComment=Gestor de archivos con tema aislado\nExec="'+str(dest/'run.sh')+'" %U\nIcon='+str(assets/'dragon-icon.png')+'\nTerminal=false\nCategories=System;FileTools;FileManager;\nStartupNotify=true\nDBusActivatable=false\n')
(stage/'.dfe-owned').write_text('dolphin-dark-fantasy-v0.1.2\n')
PY
chmod 700 "$stage/install/run.sh" "$stage/install/uninstall.sh"
# Do not overwrite preexisting locations, including those created during the build.
mv -T --no-clobber -- "$stage/install" "$dest"
[[ ! -e "$stage/install" ]] || { echo 'Destino ocupado durante la instalación.' >&2; exit 1; }
if ! ln -- "$stage/entry" "$entry"; then
    echo "No se creó el acceso directo; puedes abrir $dest/run.sh o desinstalarlo." >&2
    exit 1
fi
printf '\nInstalación de prueba lista: %s\n' "$dest/run.sh"
printf 'Para desinstalar: %s\n' "$dest/uninstall.sh"
