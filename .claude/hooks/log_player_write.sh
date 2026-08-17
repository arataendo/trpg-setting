#!/usr/bin/env bash
# PostToolUse hook: append an audit log entry whenever a player's save-slot file changes.
set -euo pipefail

input="$(cat)"
file_path="$(echo "$input" | jq -r '.tool_input.file_path // empty')"

if [ -z "$file_path" ]; then
  exit 0
fi

rel_path="${file_path#"$CLAUDE_PROJECT_DIR"/}"

case "$rel_path" in
  players/*/sessions/_changelog.md)
    # avoid logging writes to the changelog file itself
    exit 0
    ;;
  players/*/*)
    slug="$(echo "$rel_path" | cut -d/ -f2)"
    changelog="$CLAUDE_PROJECT_DIR/players/$slug/sessions/_changelog.md"
    mkdir -p "$(dirname "$changelog")"
    printf -- '- %s: %s を更新\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$rel_path" >> "$changelog"
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
