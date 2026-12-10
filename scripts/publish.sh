#!/usr/bin/env bash
# Maintainer helper for the initial public publication, not an installer.
set -Eeuo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
repo=EDER1002/dolphin-dark-fantasy
tag=v0.1.2-alpha
name=dolphin-dark-fantasy-$tag
for cmd in git gh cmake ctest c++ python3; do command -v "$cmd" >/dev/null || { echo "Missing: $cmd" >&2; exit 1; }; done
[[ ! -e .git ]] || { echo 'This helper requires a fresh extraction; no existing git repository will be modified.' >&2; exit 1; }
[[ $(gh api --hostname github.com user --jq .login | tr '[:upper:]' '[:lower:]') == eder1002 ]] || { echo 'Wrong GitHub account.' >&2; exit 1; }
if gh repo view "$repo" --json nameWithOwner >/dev/null 2>&1; then echo 'Repository already exists; no changes made.' >&2; exit 1; fi
git var GIT_AUTHOR_IDENT >/dev/null
git var GIT_COMMITTER_IDENT >/dev/null
bash scripts/validate.sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel 2
ctest --test-dir build --output-on-failure
printf '\nReview ASSETS.md, verify actual Dolphin manually (docs/TESTING.md), and confirm the initial public upload of %s.\n' "$repo"
read -r -p 'Type PUBLICAR to continue: ' answer
[[ $answer == PUBLICAR ]] || { echo 'Cancelled. Nothing uploaded.'; exit 0; }
git init -b main
# Stage exactly the verified files, never arbitrary local assets or build output.
python3 - <<'PY'
import pathlib, subprocess
paths=[]
for line in pathlib.Path('SHA256SUMS').read_text().splitlines():
    digest, name=line.split('  ',1)
    p=pathlib.Path(name)
    assert len(digest)==64 and not p.is_absolute() and '..' not in p.parts and p.is_file() and not p.is_symlink()
    paths.append(str(p))
subprocess.run(['git','add','--',*paths,'SHA256SUMS'],check=True)
PY
git diff --cached --check
git commit -m 'Initial public alpha of Dolphin Dark Fantasy Edition'
git tag -a "$tag" -m 'Dolphin Dark Fantasy Edition v0.1.2-alpha'
bash scripts/package.sh
gh repo create "$repo" --public --description 'An isolated Dark Fantasy visual extension for KDE Dolphin, built with C++ and Qt6.' --source=. --remote=origin --push
git push origin "refs/tags/$tag"
gh repo edit "$repo" --add-topic arch-linux,hyprland,kde,dolphin,qt6,cpp,dark-fantasy,linux-customization,ricing
# Draft first: inspect assets and CI before making the prerelease visible.
gh release create "$tag" --repo "$repo" --verify-tag --draft --prerelease --title 'Dolphin Dark Fantasy Edition v0.1.2-alpha' --notes-file RELEASE_NOTES.md "dist/$name.zip" "dist/$name.tar.gz" "dist/$name-SHA256SUMS.txt"
gh repo view "$repo" --json url,visibility
printf '\nDraft created. Review CI and release, then publish with:\n'
printf 'gh release edit %s --repo %s --draft=false --prerelease\n' "$tag" "$repo"
