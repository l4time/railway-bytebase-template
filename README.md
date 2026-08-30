# Bytebase

Deploy Bytebase `3.19.1` with a Railway-native Postgres metadata database,
private database wiring, a public HTTPS route, and a `/healthz` health check.

[Deploy Bytebase](https://railway.com/deploy/bytebase-on-railway)

This repository is a small deployment wrapper. It is not the Bytebase
application and does not include Bytebase Enterprise entitlements.

## Architecture

| Service | Exposure | Purpose |
|---|---|---|
| `bytebase` | Public HTTPS on port `8080` | Bytebase UI and API |
| `Postgres` | Private Railway network | Users, projects, policies, audit data, and integration metadata |

The app container is replaceable. Persistent Bytebase metadata belongs in
Postgres. The base template does not expose Postgres through a public TCP proxy
and does not create target databases.

## First Login

1. Deploy the template and wait for both services to become healthy.
2. Open the generated public domain for `bytebase`.
3. Create the first account immediately and confirm that it has the expected
   workspace-owner or administrator access before inviting anyone else.
4. Confirm `BYTEBASE_EXTERNAL_URL` is the exact generated public HTTPS URL; the
   wrapper passes it to Bytebase as its canonical external address.
5. Configure projects, environments, and target databases in Bytebase using
   least-privilege credentials.

Do not connect production databases until access controls, backups, and network
reachability have been reviewed.

## Variables

The base template wires all required values. See
[Environment variables](docs/environment-variables.md) for classifications and
safe handling.

| Variable | Classification | Purpose |
|---|---|---|
| `PORT` | Required, non-secret | App port; defaults to `8080` |
| `PG_URL` | Required, secret reference | Private Postgres metadata connection |
| `BYTEBASE_EXTERNAL_URL` | Required, non-secret | Canonical public HTTPS URL passed through `--external-url` |
| `BYTEBASE_DATA_DIR` | Optional, non-secret | Runtime data path; defaults to `/var/opt/bytebase` |

Target-database passwords, identity-provider secrets, Git tokens, and
integration keys are not base-template variables. Add them only through
upstream-documented configuration paths. Never post variable values or raw
connection strings in an issue.

## Operations

During a normal boot, the wrapper starts Bytebase, connects to `PG_URL`, runs
any version-appropriate metadata initialization, binds to `PORT`, and becomes
healthy at `/healthz`. Use Railway deployment and service logs to diagnose
startup; redact URLs, credentials, tokens, cookies, and database contents
before sharing excerpts.

Restarting or redeploying the app should preserve metadata while the same
Postgres service remains attached. A restart is not a backup.

Before backing up or restoring, stop the Bytebase app so the metadata database
is not being changed. Back up Postgres independently of the app container.
Restore into an isolated Postgres service first, verify login and representative
metadata, then switch `PG_URL` only during a controlled maintenance window.
These backups cover Bytebase metadata, not databases managed by Bytebase.

The image is intentionally pinned to `3.19.1`. Do not change the tag without a
separate upgrade test and a verified Postgres backup. Bytebase metadata
migrations may make downgrades unsafe: never start `3.19.1` against metadata
already migrated by a newer release. Rollback requires restoring the
pre-upgrade Postgres backup and then starting the matching `3.19.1` image.

Detailed procedures are in [Operations](docs/operations.md).

## Troubleshooting

- `/healthz` fails: check app logs, confirm `PORT=8080`, and verify that
  `PG_URL` is present and privately reachable.
- The UI loads but its canonical external address is wrong: make
  `BYTEBASE_EXTERNAL_URL` exactly match the public HTTPS URL, then restart.
- Login or metadata disappears: verify the same Postgres service and `PG_URL`
  reference are still attached; do not initialize a replacement database over
  the incident.
- A target database cannot connect: check its firewall, allowlist, TLS mode,
  hostname, port, and credentials. This template does not create VPNs, peering,
  or fixed-egress connectivity.
- An upgrade fails: stop the app and follow the restore procedure. Do not point
  the old image at metadata touched by the failed newer version.

## Support and Limits

Template support covers the wrapper, Railway service topology, variables,
health check, and these deployment procedures. Bytebase product behavior,
licensing, database permissions, identity providers, corporate networking, and
custom integrations belong to Bytebase or the relevant provider.

Read [Support](docs/support.md) before filing a structured
[bug report](.github/ISSUE_TEMPLATE/bug.yml) or
[configuration question](.github/ISSUE_TEMPLATE/configuration.yml). Security
reports must follow [SECURITY.md](SECURITY.md), not a public issue.

Known limits:

- Bytebase is fixed at `3.19.1`; this kit makes no compatibility claim for
  later versions.
- The template does not configure SSO, GitOps, webhooks, AI integrations,
  target databases, backups, VPNs, or private-cloud peering.
- Feature availability follows the upstream Bytebase edition and license.
- Restores and upgrades require an operator-controlled maintenance window.

## Repository Documents

See the [documentation index](docs/README.md), [license](LICENSE),
[upstream notice](NOTICE.md), [trademark notice](TRADEMARKS.md), and
[changelog](CHANGELOG.md).
