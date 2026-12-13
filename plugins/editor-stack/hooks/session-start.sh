#!/bin/sh
# Print the editor-mode mandate unless the sheet says `session hook: off`.
set -eu
sheet="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/editor-stack.md"
if [ "${EDITOR_STACK_SESSION_HOOK:-}" = off ]; then exit 0; fi
if [ -r "$sheet" ] && grep -qix 'session hook: *off' "$sheet"; then exit 0; fi
cat "${CLAUDE_PLUGIN_ROOT}/hooks/session-start-context.md"
