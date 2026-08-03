# Plan Format Rules

Plans in this project follow a strict format to ensure they remain useful for both humans and AI agents.

## Rules

1. **No code blocks in plans.** Plans describe WHAT to build, not HOW. Implementation details belong in code files, not planning documents.

2. **Plain English tasks.** Every phase task must be understandable by a non-developer. Avoid jargon, framework-specific terms, or implementation detail.

3. **Checkbox tasks.** Each phase uses `- [ ] task description` format so progress can be tracked.

4. **Phase structure.** Plans always have at least:
   - Phase 1: Core value (smallest useful version)
   - Phase 2: Secondary features
   - Phase 3: Polish and edge cases

5. **Scope clarity.** Every plan must have explicit "Must-have now", "Nice later", and "Not for v1" sections.

6. **No deployment in plan.** Infrastructure, hosting, and deployment are out of scope. If needed later, consult Granlund IT (Azure).

7. **Constitution check.** Every plan ends with a constitution compliance checklist.

## Template location

The plan template lives at `.claude/templates/plan-template.md`. The planner agent uses this when creating `plans/plan.md`.

## Scaffold marker

After the scaffold-builder completes successfully, it appends `Scaffolded: yes` to the plan. This marker gates the implementer — no implementation begins without it.
