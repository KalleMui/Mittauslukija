# Granlund Vibe Kit

This project has not been initialized yet.

## Workflow

1. **Plan first.** If `plans/plan.md` is missing, switch to `/plan` mode or tell Claude you need planning. The planner should stay in question mode first, ask a lot of plain-language questions, and only write `plans/plan.md` after the scope is clear and confirmed.
2. **Create a branch.** Before scaffold or build work, create or switch to a feature branch. Project file edits on `main` should be blocked.
3. **Scaffold.** Once a plan exists, ask me to set up the project. I'll delegate to scaffold-builder.
4. **Build.** Ask me to implement features. I'll delegate to implementer, who works phase by phase.
   A guardrail blocks Claude Write/Edit app-code changes until plans/plan.md exists. No need to use slash commands - just describe what you want.

## Git Discipline

- Use the local `git` CLI during scaffold and build work for branch checks, status checks, and clean commit checkpoints.
- If `git` is not installed on the machine, install it first before scaffold or build work starts.
- Always work on a feature branch, not `main`.
- Use small reviewable commits during scaffold and implementation.
- Check git health before building: confirm a repo exists, confirm the current branch, and avoid detached HEAD.
- After each meaningful checkpoint, Claude should suggest the next `git status`, `git add`, and `git commit` commands.
- Branch name format: `feature/AI-{ticket}-short-description`.

## Planning Style

- Ask non-technical questions first.
- Focus on what people need to do, what inputs they have, what output they need, and what success looks like.
- Do not start by asking about languages, frameworks, architecture, or cloud setup.
- Ask follow-up questions until the scope is clear enough to avoid guesswork.
- Keep the initial plan local-first.
- Do not put deployment work into the plan. If deployment is needed later, Granlund uses Azure and the engineer should consult Granlund IT.

## Co-worker Routing

Claude proactively delegates to the right co-worker without waiting to be asked.
The build sequence is: **planner → plan-evaluator → scaffold-builder → implementer**.
After each implementer phase: offer **code-reviewer**, and if auth/PII/external APIs are involved, also offer **security-reviewer**.
Engineers never need to type slash commands — just describe what you need.

### Combined Routing: Superpowers + Project Agents

Project agents (`.claude/agents/`) own the **build sequence** — planning, scaffolding, implementation, review. The superpowers plugin provides **supplementary skills** (general coding patterns, refactoring, explanations). Neither replaces the other; they work together.

**Rules:**
- For build workflow tasks (plan, scaffold, implement, review), ALWAYS route to the project agent first.
- Superpowers skills augment the project agent's work — they do not bypass it.
- If a plan exists and scaffold is complete (`Scaffolded: yes` in plan), launching multiple implementer subagents on separate files/phases is encouraged for speed.
- When spawning parallel subagents, each must still read `plans/plan.md` and `constitution.md` before editing.

@AGENTS.md

## Audience

Mechanical and civil engineers. No developer jargon in UI, docs, or error messages.

## Non-Negotiables

@constitution.md

## Rules

@.claude/rules/git.md
@.claude/rules/security.md