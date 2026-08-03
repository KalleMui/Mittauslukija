#!/bin/bash
# Stop hook - warn if source files exist but no tests.

if [ ! -d "${CLAUDE_PROJECT_DIR}/src" ]; then
  exit 0
fi

SRC_COUNT=$(find "${CLAUDE_PROJECT_DIR}/src" -type f \( -name '*.py' -o -name '*.ts' -o -name '*.tsx' -o -name '*.cs' \) 2>/dev/null | wc -l | xargs)
if [ "$SRC_COUNT" -lt 3 ]; then
  exit 0
fi

TEST_COUNT=$(find "${CLAUDE_PROJECT_DIR}" \
  -path '*/node_modules' -prune -o \
  -path '*/.venv' -prune -o \
  -type f \( -name '*_test.py' -o -name 'test_*.py' -o -name '*.test.ts' -o -name '*.test.tsx' -o -name '*.spec.ts' -o -name '*Tests.cs' \) \
  -print 2>/dev/null | wc -l | xargs)

if [ "$TEST_COUNT" -eq 0 ]; then
  jq -n '{
    systemMessage: "Reminder: source files exist but no test files were found. Write tests before considering the work complete."
  }'
fi

exit 0