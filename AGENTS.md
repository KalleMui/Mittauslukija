# Granlund Vibe Kit - Co-worker Routing

Claude Code loads this file because `CLAUDE.md` imports it with `@AGENTS.md`.
Actual auto-delegation comes from each `.claude/agents/*.md` `description` field.

## Build Workflow Handoff Chain

Follow this sequence when building a new project. Claude should proactively offer to move to the next step after each one completes.

```
planner  →  plan-evaluator  →  scaffold-builder  →  implementer
                                                         ↓
                                               code-reviewer (after each phase)
                                                         ↓
                                       security-reviewer (if Yellow/Red zone or PII/auth/external API)
```

- After `planner` writes a plan: offer to run `plan-evaluator` before scaffolding.
- After `plan-evaluator` approves: offer to run `scaffold-builder`.
- After `scaffold-builder` sets up the project (marks `Scaffolded: yes`): offer to start `implementer` on phase 1.
- After each `implementer` phase completes: offer to run `code-reviewer`.
- After any phase that touches auth, PII, or external APIs: also offer `security-reviewer`.

## Trigger Routing Table

| Engineer says / needs | Claude should delegate to |
|---|---|
| "I want to build...", "help me plan..." | `planner` |
| "review this plan", "tighten the plan", "is this overengineered" | `plan-evaluator` |
| "scaffold this", "set up the project" | `scaffold-builder` |
| "build phase 1", "implement this feature" | `implementer` |
| "review my code", "check for bugs" | `code-reviewer` |
| "is this safe?", "security check", external API/PII/auth changes | `security-reviewer` |
| "simplify this", "make this cleaner", "reduce complexity" | `code-simplifier` |
| "why can't I push?", "clean up the repo" | `repo-hygiene` |
| "where is...", "how does this work?", "find..." | `explorer` |

## Combined Routing: Superpowers + Project Agents

Project agents (`.claude/agents/`) own the **build sequence** — planning, scaffolding, implementation, review. The superpowers plugin provides **supplementary skills** (general coding patterns, refactoring, explanations). Neither replaces the other; they work together.

**Rules:**
- For build workflow tasks (plan, scaffold, implement, review), ALWAYS route to the project agent first.
- Superpowers skills augment the project agent's work — they do not bypass it.
- If a plan exists and scaffold is complete (`Scaffolded: yes` in plan), launching multiple implementer subagents on separate files/phases is encouraged for speed.
- When spawning parallel subagents, each must still read `plans/plan.md` and `constitution.md` before editing.

## Delegation Rules

- Prefer the most specific co-worker.
- If `plans/plan.md` is missing, planning stays in discovery mode until enough context is gathered.
- Planning questions should be plain-language and non-technical unless the engineer asks for technical options.
- Use `plan-evaluator` before scaffolding when a plan feels unclear, bloated, repetitive, or too solution-first.
- Use `security-reviewer` for safety-sensitive changes even if `code-reviewer` also runs.
- Use `code-simplifier` only after behavior is understood and tests exist or can be added.
- Engineers do not need to type slash commands for routing.
- Claude should proactively offer the next step in the handoff chain; the engineer should not have to ask.