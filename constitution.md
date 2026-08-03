# Granlund Constitution

Non-negotiable rules for every project built with the Granlund Vibe Kit.

- **Azure only.** All deployments target Azure (North Europe / Finland). No AWS, GCP, Vercel.
- **No custom auth.** Use Azure AD / Entra ID. Never build login forms or password storage.
- **Secrets in Key Vault.** Never hardcode secrets. .env is local dev only, always gitignored.
- **Parameterized queries only.** Never concatenate user input into SQL.
- **No PII in logs.** No names, emails, national IDs, phone numbers. Use Azure Monitor.
- **Plain language.** All UI text understandable by building managers, not developers.
- **Brand compliance.** Any UI work must use Granlund colors, fonts, and logo, documented in the approved plan or implementation guidance.
- **Tests before merge.** Happy path + edge case + error case. CI must pass.
- **Branch + PR always.** Never commit to main. Conventional commits: feat:, fix:, docs:, chore:, security:
- **Zone classification.** Every project declares 🟢/🟡/🔴 in its plan. Zone sets review + CI depth.
- **Environment isolation.** Python projects use uv or poetry with a lockfile. Node projects pin version in .nvmrc or package.json engines. All projects ship one-command setup (`make setup`, `npm run setup`, or equivalent). Never install packages globally.