#!/bin/sh
# Installs Engram (github.com/ManojRakshu/engram, MIT) with the Go and Rust language adapters,
# and indexes the repo you run it in. Needs git, node 22+ and network on the first run.
#   sh install.sh            # install + index the current repo
#   sh install.sh --no-index # install only
set -e
TARGET=$(pwd)
HERE=$(cd "$(dirname "$0")" && pwd)
DEST="${ENGRAM_HOME:-$HOME/.engram}/app"
if [ -d "$DEST/.git" ]; then git -C "$DEST" pull -q --ff-only || true; else git clone -q --depth 1 https://github.com/ManojRakshu/engram "$DEST"; fi
cd "$DEST"
npm install --no-audit --no-fund --silent
for p in "$HERE"/patches/*.patch; do
  [ -e "$p" ] || continue
  if patch -p1 -R --dry-run --silent < "$p" >/dev/null 2>&1; then
    echo "patch already applied: $(basename "$p")"
    continue
  fi
  patch -p1 -N -r - < "$p" || { echo "failed to apply $(basename "$p")" >&2; exit 1; }
done
mkdir -p "$HOME/.local/bin"
cp "$HERE/bin/engram" "$HOME/.local/bin/engram"
chmod +x "$HOME/.local/bin/engram"
"$HOME/.local/bin/engram" db start >/dev/null 2>&1 || true
if [ "$1" != "--no-index" ]; then "$HOME/.local/bin/engram" index --root "$TARGET"; fi
echo "ok: engram at $HOME/.local/bin/engram, graph data in $HOME/.engram"
