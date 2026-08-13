#!/usr/bin/env bash
# uchiawase-first スキルを Claude Code にインストールするスクリプト (macOS / Linux)
# 使い方: curl -fsSL https://raw.githubusercontent.com/wenguangzhao/starter-guide/main/install.sh | bash
set -euo pipefail

DEST="$HOME/.claude/skills/uchiawase-first"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL https://github.com/wenguangzhao/starter-guide/archive/refs/heads/main.tar.gz | tar -xz -C "$TMP"
mkdir -p "$DEST"
cp -r "$TMP"/starter-guide-*/skills/uchiawase-first/. "$DEST"

echo "[OK] uchiawase-first スキルをインストールしました: $DEST"
echo "Claude Code を再起動すると有効になります。"
