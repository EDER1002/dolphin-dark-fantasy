#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
find . -type f ! -name SHA256SUMS ! -path './.git/*' ! -path './build/*' ! -path './build-*/*' ! -path './dist/*' ! -path './private/*' -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > SHA256SUMS
