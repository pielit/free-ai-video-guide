#!/usr/bin/env bash
# One-command launcher for WanGP (free local AI video generation, browser UI).
# Clones (or updates) WanGP, then tells you how to install and start it.
#
# Usage:  bash setup.sh [target-directory]
set -euo pipefail

TARGET_DIR="${1:-WanGP}"
REPO_URL="https://github.com/deepbeepmeep/WanGP.git"

if [ -d "$TARGET_DIR/.git" ]; then
  echo "→ WanGP sudah ada di '$TARGET_DIR' — mengemas kini (git pull)..."
  git -C "$TARGET_DIR" pull --ff-only
else
  echo "→ Mengklon WanGP ke '$TARGET_DIR'..."
  git clone --depth 1 "$REPO_URL" "$TARGET_DIR"
fi

echo
echo "✅ Siap. Langkah seterusnya:"
echo "   cd $TARGET_DIR"
echo "   bash scripts/install.sh   # Windows: scripts\\install.bat"
echo "   bash scripts/run.sh      # Windows: scripts\\run.bat — UI terbuka dalam pelayar"
echo
echo "⚠️  Keperluan kasar: GPU NVIDIA GTX 10XX+ (4GB+ VRAM), 8GB+ RAM, ~10-30GB cakera untuk model."
echo "   WanGP percuma untuk kegunaan tempatan — baca fail LICENSE untuk terma penuh."