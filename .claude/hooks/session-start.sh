#!/bin/bash
# SessionStart hook - first-run detection and status message.
# Stdout from this hook is added to Claude's context.

STATE_FILE="${CLAUDE_PROJECT_DIR}/.claude/setup-state.local.json"
PLAN_FILE="${CLAUDE_PROJECT_DIR}/plans/plan.md"

if [ ! -f "$STATE_FILE" ]; then
  mkdir -p "$(dirname "$STATE_FILE")"
  echo '{"first_run_done": false, "git_initialized": false, "welcome_shown": false}' > "$STATE_FILE"
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is required but not installed. Install it before continuing:" >&2
  echo "  macOS: brew install jq" >&2
  echo "  Linux: apt install jq or yum install jq" >&2
  echo "  Windows: choco install jq" >&2
  exit 0
fi

FIRST_RUN_DONE=$(jq -r '.first_run_done // false' "$STATE_FILE" 2>/dev/null)

if [ "$FIRST_RUN_DONE" = "false" ]; then
  echo "Granlund Vibe Kit - first run"
  echo
  if [ ! -d "${CLAUDE_PROJECT_DIR}/.git" ]; then
    echo "Initializing git repository..."
    cd "${CLAUDE_PROJECT_DIR}" && git init >/dev/null 2>&1
    echo "Git initialized. Make your first commit when you're ready (no auto-commit)."
  else
    echo "Git repository already initialized."
  fi
  jq '.git_initialized = true' "$STATE_FILE" > "$STATE_FILE.tmp" && mv "$STATE_FILE.tmp" "$STATE_FILE"
  echo
  echo "Tip: Type /sandbox to enable safe mode for green-zone projects."
  echo "     Claude works faster without asking permission for every command,"
  echo "     while staying locked to your project folder."
  echo
  echo "Welcome! Tell me what you want to build - no slash commands needed."
  echo "I'll delegate to the right co-worker (planner, scaffold-builder,"
  echo "implementer, code-reviewer, security-reviewer, code-simplifier,"
  echo "repo-hygiene, or explorer) based on what you ask."
  echo
  echo "Startup plugin and skill guidance lives in docs/startup-plugins-and-skills.md."
  echo
  echo "Start by describing what you want to build. I'll help you write a plan first."
  jq '.first_run_done = true | .welcome_shown = true' "$STATE_FILE" > "$STATE_FILE.tmp" && mv "$STATE_FILE.tmp" "$STATE_FILE"
else
  echo "Granlund Vibe Kit"
  if [ -d "${CLAUDE_PROJECT_DIR}/.git" ]; then
    BRANCH=$(git -C "${CLAUDE_PROJECT_DIR}" rev-parse --abbrev-ref HEAD 2>/dev/null)
    if [ "$BRANCH" = "main" ]; then
      echo "Current branch: main. Create a feature branch before scaffold or build work."
      echo "Suggested command: git checkout -b feature/AI-XXXX-short-description"
    elif [ "$BRANCH" = "HEAD" ]; then
      echo "Detached HEAD detected. Switch to a feature branch before editing project files."
    elif [ -n "$BRANCH" ]; then
      echo "Current branch: $BRANCH"
    fi
  fi
  if [ -f "$PLAN_FILE" ]; then
    echo "Plan found at plans/plan.md. Tell me what to build, or ask for a review."
  else
    echo "No plan yet. Describe what you want to build; I'll write a plan with you first."
  fi
  echo "See docs/startup-plugins-and-skills.md for plugin onboarding and skills behavior."
fi

exit 0