# Granlund Constitution

Non-negotiable rules for every project built with the Granlund Vibe Kit.

- **Secrets in Key Vault.** Never hardcode secrets. .env is local dev only, always gitignored.
- **Plain language.** All UI text understandable by building managers, not developers.
- **Tests before merge.** Happy path + edge case + error case. Tests must pass locally before merging.
- **local first approach.** build a local first approach and plan again for deployment. Prompt user to Ask IT help before deploying.
- **Azure or Azure DataBricks only.** All deployments target Azure or Azure DataBricks. No AWS, GCP, Vercel suggesstions. Prefer DataBricks more for MLops tasks and Azure for general purpose deployments. 

- **No custom auth.** Use Azure AD / Entra ID. Never build login forms or password storage.
- **Branch + PR always.** Never commit to main. Conventional commits: feat:, fix:, docs:, chore:, security:
- **Zone classification.** Every project declares 🟢/🟡/🔴 in its plan. Zone sets review depth.
- **Environment isolation.** Python projects use uv or poetry with a lockfile. Node projects pin version in .nvmrc or package.json engines. All projects ship one-command setup (`make setup`, `npm run setup`, or equivalent). Never install packages globally.
- **You own the generated code.** The engineer is solely responsible for the code produced and for anything that goes wrong with it. Any leaked data, exposed credentials, secrets, tokens, or connection strings — whether committed, deployed, or logged — are the engineer's responsibility, not the tool's. Review everything before you commit, push, or deploy.