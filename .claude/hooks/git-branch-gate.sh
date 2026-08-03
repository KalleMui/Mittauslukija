#!/bin/bash
# PreToolUse Write|Edit - block app work on main or detached HEAD.

INPUT=$(cat)
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty')

if [ ! -d "${CLAUDE_PROJECT_DIR}/.git" ]; then
  exit 0
fi

if echo "$FILE" | grep -qE '^(plans/|\.claude/|docs/|\.github/|CLAUDE\.md|AGENTS\.md|README|constitution|LICENSE|SECURITY|CONTRIBUTING|\.gitignore|\.editorconfig|\.env\.example)'; then
  exit 0
fi

BRANCH=$(git -C "${CLAUDE_PROJECT_DIR}" rev-parse --abbrev-ref HEAD 2>/dev/null)

if [ -z "$BRANCH" ]; then
  exit 0
fi

if [ "$BRANCH" = "HEAD" ]; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "Detached HEAD detected. Create or switch to a working branch before editing project files. Suggested flow: git checkout -b feature/AI-XXXX-short-description"
    }
  }'
  exit 0
fi

if [ "$BRANCH" = "main" ]; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "Project file edits are blocked on main. Create or switch to a feature branch first. Suggested flow: git checkout -b feature/AI-XXXX-short-description"
    }
  }'
fi

exit 0