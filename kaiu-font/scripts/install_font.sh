#!/usr/bin/env bash
# Install DFKai-SB (標楷體) for the current user so LibreOffice / fontconfig can use it.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$HERE/../assets/kaiu.ttf"
if [[ ! -f "$SRC" ]]; then
  echo "找不到 $SRC" >&2
  echo "這個 repo 不附字型檔（標楷體為商用字型）。請從 Windows 的 C:\\Windows\\Fonts 複製 kaiu.ttf 放進 assets/。" >&2
  exit 1
fi
DEST="$HOME/.local/share/fonts"
mkdir -p "$DEST"
cp -f "$SRC" "$DEST/kaiu.ttf"
fc-cache -f "$DEST" >/dev/null
echo "Installed: $DEST/kaiu.ttf"
fc-match "標楷體"
fc-match 'DFKai\-SB'
