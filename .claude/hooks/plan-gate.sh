#!/bin/bash
# PreToolUse Write|Edit - block application code until plans/plan.md exists.

INPUT=$(cat)
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty')
PLAN_FILE="${CLAUDE_PROJECT_DIR}/plans/plan.md"

if echo "$FILE" | grep -qE '^(plans/|\.claude/|docs/|\.github/|CLAUDE\.md|AGENTS\.md|README|constitution|LICENSE|SECURITY|CONTRIBUTING|\.gitignore|\.editorconfig|\.env\.example)'; then
  exit 0
fi

if [ ! -f "$PLAN_FILE" ]; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "No plan found. Tell me what you want to build and I will help you write a plan first."
    }
  }'
fi

exit 0