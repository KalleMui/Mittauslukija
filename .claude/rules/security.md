## Security Zones

| Zone | Criteria | Action |
| --- | --- | --- |
| 🟢 Green | Internal, no PII, no external APIs | Self-merge |
| 🟡 Yellow | External APIs or user data | AI team async review |
| 🔴 Red | Auth, payment, PII storage | Mandatory review |

## Secrets

- NEVER hardcode secrets, tokens, API keys, connection strings
- Azure Key Vault for all secrets
- .env files in .gitignore
- Project guardrails block writes to .env/.pem/.key
- Install `security-guidance@claude-plugins-official` and run `security-reviewer` for Claude-based security checks
- CI should include secret scanning for shared repositories