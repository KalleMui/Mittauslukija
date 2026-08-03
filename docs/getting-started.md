# Getting Started

## First run

1. Open the repository in Claude Code.
2. Run `claude`.
3. Describe the internal tool you want to build.
4. Let the planner write `plans/plan.md`.
5. Ask Claude to scaffold the project.
6. After scaffold completes (`Scaffolded: yes` appears in plan), ask to build phase 1.

No custom slash commands are required.

## How routing works

Claude uses **both** project agents and the superpowers plugin together:

- **Project agents** (`.claude/agents/`) own the build sequence — planning, scaffolding, implementation, review
- **Superpowers plugin** provides general coding skills — patterns, refactoring, explanations

Neither replaces the other. Project agents decide WHAT to build; superpowers helps with HOW.

## Parallel agents

Once scaffold is complete, Claude can spawn multiple implementer subagents to work on independent files/modules simultaneously. See [parallel-agents.md](parallel-agents.md) for details.

## Environment isolation

All projects must have isolated environments (constitution rule):
- Python: uv or poetry with lockfile
- Node: .nvmrc or engines field
- One-command setup required (`make setup`, `npm run setup`, etc.)

## Plan format

Plans use plain English, no code blocks, checkbox tasks. See [plan-format.md](plan-format.md) for the full rules.