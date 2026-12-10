#!/usr/bin/env bash
set -Eeuo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
[[ -f "$root/.dfe-owned" && -f "$root/assets/theme.qss" ]] || { echo 'Instala primero el tema.' >&2; exit 1; }
[[ -d "$root/plugins/styles" ]] || { echo 'Falta el complemento Qt.' >&2; exit 1; }
# CLI style flags apply only to this process. No environment style override exported.
# Preserve existing plugin search paths. No changes to desktop, compositor or defaults.
export DFE_ROOT="$root"
export QT_PLUGIN_PATH="$root/plugins${QT_PLUGIN_PATH:+:$QT_PLUGIN_PATH}"
exec /usr/bin/dolphin -style darkfantasy -stylesheet "$root/assets/theme.qss" --new-window "$@"
