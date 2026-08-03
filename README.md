# Granlund Vibe Kit

A Claude Code template for building internal Granlund tools with a plan -> scaffold -> build workflow.

## Start

1. Run `claude` in this repository.
2. If `plans/plan.md` is missing, switch to `/plan` mode or ask Claude to start planning.
3. Answer the planner's plain-language discovery questions.
4. Let the planner create `plans/plan.md` only after the scope summary is confirmed.
5. Create a working branch before scaffold or build work: `git checkout -b feature/AI-XXXX-short-description`
6. Ask Claude to scaffold the project.

Planning stays local-first. Do not put deployment work into the initial plan. If deployment is needed later, Granlund uses Azure and you should consult Granlund IT.

Git hygiene is part of the workflow: use a feature branch, commit in small checkpoints, and open a PR instead of working directly on `main`.

See [granlund-vibe-kit-architecture-plan.md](granlund-vibe-kit-architecture-plan.md) for the full specification.

For the supported startup model for project skills and plugin onboarding, see [docs/startup-plugins-and-skills.md](docs/startup-plugins-and-skills.md).