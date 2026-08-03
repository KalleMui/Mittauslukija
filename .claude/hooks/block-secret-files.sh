#!/bin/bash
# PreToolUse Write|Edit - block writes to secret/credential files.

INPUT=$(cat)
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty')

if echo "$FILE" | grep -qE '(^|/)\.env(\.|$)|\.(pem|key|pfx|p12|cert)$'; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "Cannot write to secret or credential files. Use Azure Key Vault instead."
    }
  }'
fi

exit 0