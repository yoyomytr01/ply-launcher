#!/usr/bin/env bash
# Arch PKGBUILD için kaynak arşivi oluşturur.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/../.." && pwd)"
out="$here/ply-launcher-local.tar.gz"

staging="$(mktemp -d)"
trap 'rm -rf "$staging"' EXIT
mkdir -p "$staging/PlyLauncher"

tar -C "$root" \
  --exclude='./node_modules' \
  --exclude='./dist' \
  --exclude='./src-tauri/target' \
  --exclude='./.smoke-game' \
  --exclude='./*.log' \
  --exclude='./icon-source.png' \
  -cf - . | tar -C "$staging/PlyLauncher" -xf -

tar -C "$staging" -czf "$out" PlyLauncher
echo "Oluşturuldu: $out"
