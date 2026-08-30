# Environment Variables

## Base Template

| Variable | Requirement | Secret | Source | Notes |
|---|---|---:|---|---|
| `PORT` | Required | No | Template default | `8080`; must match public routing |
| `PG_URL` | Required | Yes | Railway Postgres reference | Keep private; never paste into logs or issues |
| `BYTEBASE_EXTERNAL_URL` | Required | No | Generated app domain | Full public HTTPS URL, with no secret data |
| `BYTEBASE_DATA_DIR` | Optional | No | Wrapper default | `/var/opt/bytebase`; do not treat it as the metadata backup |

`PG_URL` is the only required secret-class value in the base app service. Use a
Railway reference variable from the private Postgres service. Do not replace it
with a public TCP-proxy URL for routine operation.

## Post-Deploy Integrations

Target-database credentials, SSO/OIDC/OAuth secrets, Git provider tokens,
webhook secrets, and AI integration keys are user-owned and excluded from the
base template. Configure them only through paths documented by Bytebase for
version `3.19.1` and the feature or edition in use.

## Safe Diagnostics

When sharing diagnostics:

- Include variable names and whether each value is set, not the values.
- Replace hosts, usernames, project names, and URLs with neutral placeholders.
- Never share database URLs, passwords, tokens, cookies, authorization headers,
  private keys, or complete environment exports.
- Review log excerpts line by line before attaching them to an issue.
