## Parallel Agent Launching

When a plan exists and scaffold is complete (`Scaffolded: yes` in `plans/plan.md`), speed up implementation by launching multiple subagents in parallel.

### When to use

- Multiple independent files or modules need implementation
- Different phases can be worked on simultaneously (e.g. frontend + backend)
- Tests can be written in parallel with implementation

### Rules

- Each subagent reads `plans/plan.md` and `constitution.md` before editing
- Subagents do NOT overlap on the same files
- Project agents own the build sequence (what to build)
- Built-in tools and optional runtime plugins provide implementation support when needed
- Never spawn parallel agents if scaffold is incomplete
- Each subagent must check the git branch independently
- Subagents should not make git commits — leave that to the engineer

### When NOT to use

- During planning (requires conversation, not parallelism)
- During scaffolding (must be sequential)
- When tasks have dependencies on each other
- When editing the same file from multiple agents

### Cost and quality insurance

From Anthropic's coordinator-pattern guidance ("plan big, execute small"):

- **Delegation has a floor cost.** Each subagent pays a fixed setup overhead.
  Do not over-split: splitting the same work into more, narrower briefs raises
  cost instead of lowering it. Prefer a few well-scoped subagents over many
  tiny ones — brief granularity has an optimum.
- **Match the model to the work.** Judgment and planning roles run on the most
  capable model; token-heavy reading and execution roles run on cheaper, faster
  models. Agent model choices are pinned in `.claude/agents/*.md` frontmatter.
- **Verify the decomposition, not just the outputs.** Individual task results
  can all be correct while the split of work itself is wrong. Before spawning
  the swarm, sanity-check that the task breakdown matches the plan; if the
  premise matters, spend one extra check verifying it.
- **Cap fix loops.** When a review → fix → re-review cycle runs, set an explicit
  turn limit (for example, stop after 3 attempts) and clear success criteria,
  then report back to the engineer instead of looping indefinitely.
- **The coordinator only knows what it is told.** Subagent briefs must describe
  the expected behavior accurately — a subagent cannot see another agent's
  prompt or context, so keep briefs self-contained.
