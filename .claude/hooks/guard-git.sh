#!/bin/sh
# PreToolUse guard for Bash: blocks ways around the git hooks that permission
# patterns can't catch, e.g. `git commit -m "x" --no-verify`.
# Reads the tool call as JSON on stdin; exit 2 blocks it and shows the message to Claude.

input=$(cat)

block() {
  echo "Blocked by .claude/hooks/guard-git.sh: $1. Git hooks must never be bypassed; fix the failing check instead." >&2
  exit 2
}

case "$input" in
  *--no-verify*) block "--no-verify" ;;
  *core.hooksPath*|*core.hookspath*) block "changing core.hooksPath" ;;
esac

# `git commit ... -n` (short form of --no-verify), as a separate flag anywhere after `commit`.
if printf '%s' "$input" | grep -Eq 'git[^;&|]* commit[^;&|]* -[a-zA-Z]{0,3}n[a-zA-Z]{0,3}( |\\"|"|$)'; then
  block "git commit -n"
fi

exit 0
