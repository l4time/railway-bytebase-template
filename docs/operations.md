# Operations

These procedures apply to the pinned Bytebase `3.19.1` runtime.

## Boot and Health

The wrapper reads `PORT`, `PG_URL`, `BYTEBASE_EXTERNAL_URL`, and optionally
`BYTEBASE_DATA_DIR`, then starts Bytebase. Expected startup includes a metadata
database connection and the HTTP listener. Railway checks `GET /healthz`.

If health does not become ready, inspect the app deployment logs for database,
migration, argument, or port errors. Confirm only whether required variables
are present; do not print their values.

## Logs

Use Railway deployment logs for build/start failures and service logs for
runtime behavior. Share the smallest relevant time window. Redact secrets,
database URLs, authorization data, cookies, user data, SQL contents, and private
hostnames before exporting any excerpt.

## Restart and Redeploy

A normal app restart or redeploy keeps the Postgres service unchanged and
should preserve Bytebase metadata. Verify `/healthz`, login, and one
representative project after the operation. If metadata is missing, stop and
confirm `PG_URL` still references the original Postgres service.

## Stopped Backup

1. Announce a maintenance window and stop the `bytebase` app service.
2. Confirm no Bytebase process is writing metadata.
3. Create a Railway Postgres backup or a version-compatible logical export.
4. Record the Bytebase image tag (`3.19.1`), backup time, source database, and
   encrypted storage location without recording credentials.
5. Restart the app and verify health and login.

The backup contains Bytebase metadata only. It does not back up any target
database managed through Bytebase.

## Isolated Restore

1. Keep the live app stopped or isolated.
2. Provision a separate, empty Postgres restore target.
3. Restore the backup into that isolated target.
4. Start a `3.19.1` app instance against the restored database.
5. Verify `/healthz`, login, roles, projects, policies, instance definitions,
   and representative audit metadata.
6. Only after verification, plan a maintenance-window cutover by changing
   `PG_URL`. Keep the original database intact until acceptance is complete.

Never restore over the only known-good database and never expose either
metadata database publicly to simplify the procedure.

## Updates and Rollback

This repository does not authorize a version update. Before changing the image:

1. Read upstream release and migration notes.
2. Freeze the exact target image and security evidence.
3. Take and verify a stopped pre-update Postgres backup.
4. Test the update in an isolated environment using representative restored
   metadata.
5. Verify health, login, permissions, and representative metadata before
   proposing a production change.

Metadata migrations can make a binary downgrade unsafe. Never run `3.19.1`
against metadata touched by a newer Bytebase release. Recovery means stopping
the app, restoring the pre-update database into clean state, and starting the
matching `3.19.1` image.

## Target Database Connectivity

Same-project Railway databases should use private networking where supported.
External targets must independently allow traffic from Railway and may require
TLS, firewall, allowlist, or other network controls. Use least-privilege
credentials. VPNs, peering, fixed egress, and provider-specific database
administration are outside this template.
