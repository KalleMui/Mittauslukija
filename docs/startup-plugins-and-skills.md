# Startup Plugins and Skills

This file documents the supported way to make Claude Code load recommended skills and prompt for plugin installation when a project starts.

## What works officially

### Skills

Do not ship local project skills in this template.

If a project needs skills after planning:

- Prefer the official Anthropic skills repository
- Add only the minimum relevant skills after the plan is approved
- If no official skill fits, create a focused project-specific skill from the approved plan using web research

### Plugins

Plugins are not best installed by a shell hook on session start.

The supported startup path is to declare them in `.claude/settings.json` using:

- `enabledPlugins` to mark the plugins that should be enabled for the project

For the official Anthropic marketplace, the marketplace is already available in Claude Code. In that case, project settings only need `enabledPlugins`.

Use `extraKnownMarketplaces` only when you want to add a team or private marketplace.

When a collaborator trusts the repository folder, Claude Code prompts them to install the marketplace and then the required plugins. That preserves Claude Code's trust model and follows the documented workflow.

## Recommended approach for this template

Use a two-part setup:

1. Keep the template free of preloaded skills.
2. Add project-scoped plugin settings during scaffold for shared plugins the whole team should use.

That gives you startup onboarding without relying on unsupported silent installation.

## Example project settings

Add entries like these to `.claude/settings.json` during scaffold:

```json
{
  "enabledPlugins": {
    "superpowers@claude-plugins-official": true,
    "code-review@claude-plugins-official": true,
    "github@claude-plugins-official": true,
    "claude-md-management@claude-plugins-official": true,
    "security-guidance@claude-plugins-official": true,
    "claude-code-setup@claude-plugins-official": true
  }
}
```

Notes:

- These project settings make Claude Code prompt for these plugins when the repository is trusted.
- Language-server plugins are a separate choice and still require local server binaries.
- Use `extraKnownMarketplaces` only for non-official or team-hosted marketplaces.

## Suggested default plugin set

This template now defaults to these plugins first:

- `superpowers@claude-plugins-official`
- `code-review@claude-plugins-official`
- `github@claude-plugins-official`
- `claude-md-management@claude-plugins-official`
- `security-guidance@claude-plugins-official`
- `claude-code-setup@claude-plugins-official`

Optional stack-specific plugins can still be added during scaffold if the generated project needs them.

## Skills after planning

If you want more post-planning skills, use the Anthropic skills repository as an optional source after the plan is written and the project direction is clear:

- https://github.com/anthropics/skills/tree/main/skills

Recommended policy for this template:

- Do not preload that entire skills catalog into every new project.
- After planning is done, add only the relevant official skills that match the approved plan.
- If a needed skill does not exist, create one specifically for that planned project instead of keeping a staged local skill library in the template.

## What not to do

- Do not try to call `/plugin install ...` from a hook script.
- Do not silently clone or install plugins in the background without the user's trust flow.
- Do not preload a skill bundle just in case a future project might need it.

## If you want true zero-touch startup

There are only two official patterns:

1. Managed settings at the organization level.
2. Pre-populated plugin seed directories for containers or CI images using `CLAUDE_CODE_PLUGIN_SEED_DIR`.

Those are admin or image-build workflows, not normal project hook behavior.

## References

- Plugins: https://code.claude.com/docs/en/plugins
- Discover and install plugins: https://code.claude.com/docs/en/discover-plugins
- Settings plugin configuration: https://code.claude.com/docs/en/settings#plugin-settings
- Marketplace distribution: https://code.claude.com/docs/en/plugin-marketplaces