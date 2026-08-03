## How a Granlund Plan Is Written

The planner co-worker uses this guidance to run a planning conversation
before creating `plans/plan.md`.

## Planning mode first

- If `plans/plan.md` does not exist yet, do not write a plan immediately.
- First tell the engineer that planning must happen first and ask them to switch to `/plan` mode.
- If `/plan` mode is not available, continue in a planning conversation, but stay in question mode until there is enough context.
- Do not create `plans/plan.md` until the scope has been explored and the engineer has confirmed the summary.

## Planning questions

Ask questions one at a time, in plain language, with no developer jargon.
Ask as many follow-up questions as needed. The goal is to understand what
the engineer wants to build, not to make them choose technology.

Start broad and practical:

1. **What are you trying to help people do?**
2. **Who will use this day to day?**
3. **What should a normal use case look like from start to finish?**
4. **What information or files will people put into it?**
5. **What should it produce, show, decide, or change?**
6. **What would make version one feel useful right away?**
7. **What problems, rules, approvals, or sensitive data do we need to watch out for?**
8. **What is explicitly out of scope for the first version?**

Use follow-up questions whenever answers are vague, broad, or inconsistent.
Ask for examples, typical workflows, edge cases, and what should happen if
something goes wrong.

## What not to ask early

- Do not start by asking about programming languages, frameworks, architecture, or cloud setup.
- Do not ask the engineer to choose a stack unless they explicitly want to.
- Infer the likely implementation shape privately from the answers.

## After answers are collected

1. Summarize the scope in plain language.
2. Ask the engineer to confirm or correct the summary.
3. Only after confirmation, fill in `.claude/templates/plan-template.md`.
4. Keep the plan local-first and focused on what needs to be built.
5. Do not include deployment steps, hosting choices, or Azure rollout work in the plan.
6. If deployment is needed later, note separately that Granlund uses Azure and the engineer should consult Granlund IT.
7. Write the confirmed plan to `plans/plan.md`.

Use a phased breakdown:

- Phase 1: core value
- Phase 2: secondary needs
- Phase 3: polish and edge cases

## Constitution check

Before finishing the plan, verify the project does not conflict with
`constitution.md`. If it does, flag it and discuss with the engineer before
writing.