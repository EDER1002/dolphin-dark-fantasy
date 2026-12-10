#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
tag=v0.1.2-alpha
name=dolphin-dark-fantasy-$tag
[[ -z $(git status --porcelain) ]] || { echo 'Commit changes before packaging.' >&2; exit 1; }
git rev-parse --verify "refs/tags/$tag^{commit}" >/dev/null
[[ $(git rev-parse HEAD) == $(git rev-parse "refs/tags/$tag^{commit}") ]] || { echo 'Tag must match HEAD.' >&2; exit 1; }
bash scripts/validate.sh
mkdir -p dist
git archive --format=zip --prefix="$name/" -o "dist/$name.zip" "$tag"
git archive --format=tar.gz --prefix="$name/" -o "dist/$name.tar.gz" "$tag"
(cd dist; sha256sum "$name.zip" "$name.tar.gz" > "$name-SHA256SUMS.txt"; sha256sum -c "$name-SHA256SUMS.txt")
