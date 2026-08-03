# Parallel Agent Launching

When a plan exists and scaffold is complete (`Scaffolded: yes` in `plans/plan.md`), you can speed up implementation by launching multiple subagents in parallel.

## When to use parallel agents

- Multiple independent files or modules need implementation
- Different phases can be worked on simultaneously (e.g. frontend + backend)
- Tests can be written in parallel with implementation

## How it works

1. The **implementer** agent reads the plan and identifies independent tasks
2. Claude spawns subagents — each gets a specific file or module scope
3. Each subagent reads `plans/plan.md` and `constitution.md` before editing
4. Subagents do NOT overlap on the same files

## Rules

- Both superpowers skills AND project agents work together in each subagent
- Project agents own the build sequence (what to build)
- Superpowers provides general coding skills (how to build)
- Never spawn parallel agents if scaffold is incomplete
- Each subagent must check the git branch independently
- Subagents should not make git commits — leave that to the engineer

## When NOT to use parallel agents

- During planning (requires conversation, not parallelism)
- During scaffolding (must be sequential)
- When tasks have dependencies on each other
- When editing the same file from multiple agents

## Example triggers

- "Build the API routes and the frontend components in parallel"
- "Write tests for modules A, B, and C simultaneously"
- "Implement phase 1 tasks that don't depend on each other"
