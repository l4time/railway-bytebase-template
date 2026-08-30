# Bytebase Template Packaging Inventory

Status: product-kit inventory for the published `3.19.1` wrapper. A later
version update requires a separate proof and approval.

| Field | Answer |
|---|---|
| Source type | Public Docker image |
| Source repo/image and branch/tag | Wrapper repository plus `bytebase/bytebase:3.19.1` |
| Upstream version pinned | `3.19.1`; no later-version compatibility claim |
| Railway services | `bytebase` app service; `postgres` Railway native Postgres service |
| Start commands | Wrapper executes `bytebase --port "$PORT" --data "$BYTEBASE_DATA_DIR"` and adds `--external-url "$BYTEBASE_EXTERNAL_URL"` when the value is present |
| Health checks | `GET /healthz` on the Bytebase app service |
| Public routing | Public HTTP route to `bytebase` on port `8080`; `BYTEBASE_EXTERNAL_URL` records that canonical public address |
| Private networking | App-to-Postgres metadata uses Railway private/reference wiring through `PG_URL`; the base topology does not expose a public Postgres TCP proxy |
| Native databases / Redis / Buckets | Railway native Postgres only; no Redis or Buckets planned |
| Volumes and mount paths | No app volume in the published wrapper; metadata persistence is assigned to Railway Postgres |
| Required variables | `PORT=8080`; `PG_URL`; `BYTEBASE_EXTERNAL_URL` |
| Optional variables | None for base deploy. SSO/OIDC/OAuth, GitOps, webhooks, target DB credentials, and AI integrations are post-deploy/user-configured and must not be collected by base template variables |
| Generated secrets | None currently expected beyond Railway-generated Postgres credentials/reference variables |
| User-supplied secrets | None for base deploy. Target DB credentials, identity provider secrets, Git provider tokens, and integration keys are user-owned and must not be requested by template setup |
| Config-as-code files | `Dockerfile`, `start.sh`, and `railway.json`; runtime bytes remain outside this documentation retrofit |
| README/changelog/docs | Root README; environment-variable, operations, support, build, marketplace, QA, and inventory docs; changelog; contribution and conduct guidance; security, license, notice, and trademark files |
| Issue intake | Structured bug and configuration forms with required no-secrets acknowledgements; blank issues disabled; documented labels |
| Screenshots/demo assets | None. `assets/README.md` records the explicit no-asset state and provenance requirements |
| Update strategy | Pinned Docker image with manual update story; refresh upstream release notes, back up Postgres, test in disposable/staging before changing tag |
| Support boundary | Template supports Railway deployment shape, variables, health checks, persistence docs, and safe defaults. Upstream Bytebase behavior, enterprise licensing, SSO providers, Git providers, target database networks, and user-modified public metadata DB exposure are outside template support |

## Quality-Gap Package Principles

- Use a pinned Bytebase image, not `latest`.
- Prefer Railway native Postgres over a custom Postgres image.
- Keep metadata Postgres private; do not make a public TCP proxy part of the base package.
- Pass the canonical public URL through `--external-url`.
- Document first-admin, external URL, backups, target DB connectivity, and edition/license caveats.
- Do not expand claims beyond the monitored published `3.19.1` contract.
