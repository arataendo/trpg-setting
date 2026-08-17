#!/usr/bin/env bash
# PreToolUse hook: block direct Edit/Write/MultiEdit to world/ canon files.
# Exception: world/canon_log.md, which is the append-only mutable part of canon.
set -euo pipefail

input="$(cat)"
file_path="$(echo "$input" | jq -r '.tool_input.file_path // empty')"

if [ -z "$file_path" ]; then
  exit 0
fi

rel_path="${file_path#"$CLAUDE_PROJECT_DIR"/}"

case "$rel_path" in
  world/canon_log.md)
    exit 0
    ;;
  world/*)
    echo "ブロック: '$rel_path' は正典ファイルです。直接編集せず、新しい設定は world/canon_log.md に追記してください。" >&2
    echo "既存ファイル本体の書き換えはユーザーの明示的な指示があるときのみ許可されます。ユーザーに確認するか、ユーザー自身に編集してもらってください。" >&2
    exit 2
    ;;
  *)
    exit 0
    ;;
esac
