#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$REPO_DIR/config"
TARGET_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
TARGET="$TARGET_DIR/config.ghostty"

mkdir -p "$TARGET_DIR"

if [[ -e "$TARGET" && ! -L "$TARGET" ]]; then
    echo "Backing up existing config to $TARGET.bak"
    mv "$TARGET" "$TARGET.bak"
fi

ln -sf "$SOURCE" "$TARGET"
echo "Linked $SOURCE -> $TARGET"
