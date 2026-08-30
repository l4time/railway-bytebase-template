# Changelog

All notable wrapper and documentation changes are recorded here. Bytebase
application changes belong to the upstream Bytebase release notes.

## Unreleased — 2026-08-31 repository-only retrofit

- Removed “on Railway” from the repository heading.
- Added direct deployment, first-login, architecture, variable, operations,
  backup/restore, update, troubleshooting, support, and limits documentation.
- Added structured issue intake, security guidance, contribution governance,
  legal notices, label definitions, and an explicit asset-provenance record.
- Preserved the runtime contract and Bytebase `3.19.1` pin.

This update changes documentation and repository support assets only. The
protected runtime bytes and public template configuration remain unchanged:
image pin, services, topology, variables, health path, and runtime behavior are
the existing public `3.19.1` contract.

## Public `3.19.1` baseline — publication date not recorded locally

The public baseline observed before this retrofit is:

- Repository commit:
  `8e8007edd1b8cdd61b12756cdde4c98bc8059fc9`
- Repository tree:
  `8cca7533de05b53b7ebb52672c6af2e73255620d`
- Wrapper runtime: `Dockerfile`, `start.sh`, and `railway.json`
- Upstream image: `bytebase/bytebase:3.19.1`
- Services: Bytebase application plus Railway-native Postgres
- Health check: `/healthz`

The exact initial public-template date is not established by this repository
record, so this entry does not invent one.

## Update and Recovery Policy

The wrapper follows a manually reviewed, pinned-image strategy; it does not
track `latest`. A proposed runtime update requires a separate immutable-image,
migration, backup/restore, deploy, and consumer-smoke proof.

Rollback is state-aware. Never run `3.19.1` against Postgres metadata migrated
by a newer Bytebase release. Recover by stopping the app, restoring the
pre-update Postgres backup into clean state, and starting the matching wrapper
revision and `3.19.1` image.
