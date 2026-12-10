#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
sha256sum -c SHA256SUMS
for f in install.sh uninstall.sh run.sh scripts/*.sh; do bash -n "$f"; done
python3 - <<'PY'
from pathlib import Path
import xml.etree.ElementTree as ET
for p in Path('assets').glob('*.svg'): ET.parse(p)
assert Path('assets/background.jpg').read_bytes()[:2] == b'\xff\xd8'
assert Path('assets/dragon-icon.png').read_bytes()[:8] == b'\x89PNG\r\n\x1a\n'
assert not Path('assets/goblins.jpg').exists()
assert not Path('assets/design-reference.webp').exists()
source=Path('src/style.cpp').read_text()
assert 'QIcon::setThemeName' not in source and 'QIcon::setThemeSearchPaths' not in source
assert '/assets/background.jpg' in source
assert "str(assets/'dragon-icon.png')" in Path('install.sh').read_text()
print('PASS: SVG, image signatures, public asset policy, native icon checks')
PY
