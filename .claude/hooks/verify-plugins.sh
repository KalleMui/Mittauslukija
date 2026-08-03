#!/bin/bash
# SessionStart hook - verify that required plugins are installed and functional.
# Stdout from this hook is added to Claude's context.
# This runs BEFORE any work begins. If plugins are missing, warn the engineer.

SETTINGS_FILE="${CLAUDE_PROJECT_DIR}/.claude/settings.json"

if [ ! -f "$SETTINGS_FILE" ]; then
  echo "⚠️  No .claude/settings.json found. Cannot verify plugins."
  exit 0
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "⚠️  jq not installed — cannot verify plugins. Install jq first."
  exit 0
fi

# Extract required plugins from settings.json
REQUIRED_PLUGINS=$(jq -r '.enabledPlugins // {} | keys[]' "$SETTINGS_FILE" 2>/dev/null)

if [ -z "$REQUIRED_PLUGINS" ]; then
  echo "✓ No plugins declared in settings.json."
  exit 0
fi

echo "Plugin verification:"
MISSING_COUNT=0

while IFS= read -r plugin; do
  # Check if plugin is enabled (value is true)
  ENABLED=$(jq -r ".enabledPlugins[\"$plugin\"] // false" "$SETTINGS_FILE" 2>/dev/null)
  if [ "$ENABLED" = "true" ]; then
    echo "  ✓ $plugin (enabled)"
  else
    echo "  ✗ $plugin (disabled or missing)"
    MISSING_COUNT=$((MISSING_COUNT + 1))
  fi
done <<< "$REQUIRED_PLUGINS"

if [ "$MISSING_COUNT" -gt 0 ]; then
  echo
  echo "⚠️  $MISSING_COUNT plugin(s) not enabled. Run /install-plugin or trust this repo to activate them."
  echo "   Scaffolding and implementation may not work correctly without all plugins."
fi

# Verify project agents exist
AGENTS_DIR="${CLAUDE_PROJECT_DIR}/.claude/agents"
if [ -d "$AGENTS_DIR" ]; then
  AGENT_COUNT=$(find "$AGENTS_DIR" -name "*.md" | wc -l)
  echo
  echo "Project agents: $AGENT_COUNT found in .claude/agents/"
  echo "  These MUST be used for planning, scaffolding, implementing, and reviewing."
  echo "  Superpowers plugin provides general skills but must NOT replace project agents."
else
  echo
  echo "⚠️  No .claude/agents/ directory found. Project agent routing will not work."
fi

exit 0
