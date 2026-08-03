#!/bin/bash
# PreToolUse Bash - block push if repo hygiene issues are found.

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if ! echo "$COMMAND" | grep -qE '(^|[;&|][[:space:]]*)git[[:space:]]+push([[:space:]]|$)'; then
  exit 0
fi

ISSUES=""

if git ls-files --cached 2>/dev/null | grep -qE '(node_modules/|__pycache__/|\.venv/|venv/|dist/|build/|bin/|obj/|\.pytest_cache/|\.ruff_cache/)'; then
  ISSUES="${ISSUES}Build artifacts or dependencies are tracked in git.\n"
  ISSUES="${ISSUES}Update .gitignore and run: git rm -r --cached <directory>\n\n"
fi

if git ls-files --cached 2>/dev/null | grep -qE '^\.env$'; then
  ISSUES="${ISSUES}.env is tracked in git! Run: git rm --cached .env\n\n"
fi

BIG=""
while IFS= read -r file; do
  if [ -f "$file" ]; then
    SIZE=$(wc -c < "$file" 2>/dev/null | xargs)
    if [ "$SIZE" -gt 5242880 ]; then
      BIG="${BIG}  - $file ($((SIZE / 1048576))MB)\n"
    fi
  fi
done < <(git diff --cached --name-only 2>/dev/null)

if [ -n "$BIG" ]; then
  ISSUES="${ISSUES}Large files (>5MB) staged:\n${BIG}\n"
fi

if [ -n "$ISSUES" ]; then
  echo "Repo hygiene issues prevent push:" >&2
  echo -e "$ISSUES" >&2
  echo "Ask the repo-hygiene co-worker to help fix these." >&2
  exit 2
fi

exit 0