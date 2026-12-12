#!/bin/sh
# PreToolUse guard for Bash: blocks ways around the git hooks, and force or
# delete pushes, that permission patterns can't catch, e.g.
# `git commit -m "x" --no-verify` or `git push origin main --force`.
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

# Pushes that overwrite or delete remote history, wherever the flag sits:
# --force (and --force-with-lease), -f, --delete, -d, --mirror, and +ref or :ref refspecs.
if printf '%s' "$input" | grep -Eq 'git[^;&|]* push[^;&|]*( --force| --delete| --mirror| -[a-zA-Z]*[fd][a-zA-Z]*( |\\"|"|$)| [+:][^ ])'; then
  echo "Blocked by .claude/hooks/guard-git.sh: force or delete push. Push only the step's branch and main, never rewriting or deleting remote history." >&2
  exit 2
fi

exit 0
