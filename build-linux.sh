#!/usr/bin/env bash
# Arch Linux üzerinde deb + AppImage üretir.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if ! command -v npm >/dev/null 2>&1; then
  echo "npm bulunamadı. Kurulum: sudo pacman -S nodejs npm rust"
  exit 1
fi

npm ci
npm rebuild esbuild || true
npm run tauri build -- --bundles deb appimage

echo
echo "Çıktılar:"
echo "  src-tauri/target/release/bundle/deb/"
echo "  src-tauri/target/release/bundle/appimage/"
