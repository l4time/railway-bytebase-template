# Deploy and Host Bytebase

Bytebase is a database DevSecOps and change-management platform for managing database schema changes, reviews, environments, and governance workflows.

This Railway template deploys Bytebase with a pinned upstream image wrapper and Railway-native Postgres for Bytebase metadata storage.

## About Hosting Bytebase

Hosting Bytebase gives your team a self-managed control plane for database change workflows. Railway handles the app service, public HTTPS route, environment variables, health check, and Postgres metadata database so you do not have to assemble those pieces manually.

This template is intentionally small:

- One Bytebase app service.
- One Railway Postgres metadata database.
- Public HTTPS route for the Bytebase UI.
- Health check at `/healthz`.
- External URL wired from the generated Railway domain.

The base deploy does not collect target database credentials, SSO secrets, Git provider tokens, or AI keys. Configure those inside Bytebase after deployment.

## Why Use This Deployment?

- Use Railway-native Postgres for Bytebase metadata.
- Avoid hand-wiring app-to-database reference variables.
- Start from a pinned Bytebase version instead of `latest`.
- Get a public URL, health endpoint, and restart policy in one deploy.
- Keep target database and identity-provider setup separate from base template deployment.

## Common Use Cases

- Database schema review and approval workflows.
- Managing development, staging, and production database environments.
- Tracking database changes and audit history.
- Coordinating database migrations across a small team.
- Testing Bytebase before connecting production databases.

## Dependencies for Bytebase

Bytebase stores its workspace metadata in Postgres. This template creates a Railway-native Postgres service and wires Bytebase to it through Railway reference variables.

Target databases are not created by this template. Add target database connections from inside Bytebase after deployment, using least-privilege credentials and the network settings required by your database provider.

### Deployment Dependencies

| Service | Purpose |
|---|---|
| `bytebase` | Bytebase web app and API, deployed from `l4time/railway-bytebase-template`. |
| `Postgres` | Railway-native Postgres for Bytebase metadata. |

Required variables:

| Variable | Purpose |
|---|---|
| `PORT` | Bytebase app port, normally `8080`. |
| `PG_URL` | Railway Postgres metadata connection reference. |
| `BYTEBASE_EXTERNAL_URL` | Canonical public HTTPS URL passed to Bytebase through `--external-url`. |

## After Deploy

1. Open the generated Railway public URL.
2. Create the first Bytebase account.
3. Configure projects, environments, and target database instances from the Bytebase UI.
4. Back up Railway Postgres before upgrades.

Do not connect production databases until you have confirmed your admin account, access controls, backup plan, and target database network path.

## Backups and Updates

Back up the Railway Postgres service before upgrades and on a schedule appropriate for a database governance tool.

Before upgrading Bytebase:

- Read Bytebase release notes.
- Back up Railway Postgres.
- Test the new image tag in a disposable Railway project.
- Verify `/healthz`, login, and workspace metadata.
- Keep the previous image tag and the matching pre-upgrade Postgres backup
  available for recovery.

Bytebase metadata migrations can make a binary downgrade unsafe. Never start
the old Bytebase binary against metadata migrated by a newer release. To
recover, stop the app, restore the pre-upgrade Postgres backup into clean
state, and only then start the matching old image. See the exact
[update and rollback procedure](docs/operations.md#updates-and-rollback).

## Scope Boundary

This template covers the Railway deployment shape: Bytebase app, native Postgres, public routing, health check, metadata persistence, and setup documentation.

It does not provide Bytebase Enterprise licensing, SSO/OIDC provider setup, Git provider setup, production database administration, firewall/VPN/private cloud peering, or recovery from unsupported manual changes.
