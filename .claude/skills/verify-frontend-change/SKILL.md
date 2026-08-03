---
name: verify-frontend-change
description: Verify any UI change end-to-end before declaring it done.
---

# Verifying frontend changes

Never report a UI change as complete based on a successful edit alone. Verify it the way a human reviewer would:

1. Start the dev server and open the edited page in the browser.
2. Interact with the change directly. For a new control (button, input, toggle): click it, confirm the expected state change, and screenshot before/after.
3. Check the browser console: zero new errors or warnings.
4. Use the Chrome Devtools MCP, run a performance trace and audit Core Web Vitals.

If any step fails, fix the issue and rerun from step 1 — do not hand back partially verified work.

---

Source: adapted verbatim from Anthropic's "Getting started with loops" blog post
(https://claude.com/blog/getting-started-with-loops), which recommends encoding
manual verification steps as a skill so Claude can check more of its own work
end-to-end. The more quantitative the checks, the easier self-verification is.

Granlund notes:

- Step 4 is optional if the Chrome Devtools MCP is not available locally; in that
  case, still complete steps 1-3 and say plainly which checks ran.
- This complements — never replaces — the constitution's "tests before merge"
  rule (happy path + edge case + error case must pass locally).
- Skip this skill for non-UI work; backend changes are verified by running tests
  and exercising the changed code path directly.
