# Bytebase on Railway

Deploy Bytebase on Railway with a pinned upstream image, Railway-native Postgres metadata storage, and a Railway health check.

This repository is a minimal Railway wrapper around `bytebase/bytebase:3.19.1`. It exists so Railway can apply config-as-code and so Bytebase starts with the generated public URL as its external URL.

## Runtime

- Bytebase image: `bytebase/bytebase:3.19.1`
- App port: `8080`
- Health check: `/healthz`
- Metadata database: Railway Postgres via `PG_URL`

## Required Variables

| Variable | Purpose |
|---|---|
| `PORT` | Railway app port, normally `8080`. |
| `PG_URL` | Railway Postgres metadata database connection reference. |
| `BYTEBASE_EXTERNAL_URL` | Public Railway URL used by Bytebase for links, SSO, SCIM, GitOps, and webhooks. |

## Notes

- Do not expose the metadata Postgres database publicly for the base template.
- Configure target databases from inside Bytebase after deployment.
- Back up Railway Postgres before upgrades.
