# Bytebase Build Notes

## Current State

Bytebase is an already-published, monitored Railway template. The public
runtime remains pinned to `bytebase/bytebase:3.19.1` and uses:

- One Bytebase application service.
- One Railway-native Postgres metadata service over private/reference wiring.
- The `start.sh` wrapper.
- A public route on port `8080`.
- A `/healthz` health check.

The public repository baseline before this product-kit retrofit is commit
`8e8007edd1b8cdd61b12756cdde4c98bc8059fc9`, tree
`8cca7533de05b53b7ebb52672c6af2e73255620d`.

## 2026-08-31 Product-Kit Retrofit

This phase is repository-only documentation and support infrastructure:

- Expanded first-login, variable, operations, backup/restore, update,
  troubleshooting, support, and limit guidance.
- Added structured issue intake and a severity/ownership label taxonomy.
- Added security, license, upstream notice, trademark, contribution, conduct,
  changelog, and asset-provenance files.
- Removed the old product-heading suffix.

No runtime, image, start command, health path, topology, variable, Railway
resource, public template, or deployed service changed. Because the protected
runtime bytes are unchanged, this documentation-only phase needs repository QA,
not a new Railway runtime proof.

## Protected Runtime Contract

| File | SHA-256 before the retrofit |
|---|---|
| `Dockerfile` | `8cac5291e3520974f6b2190e3e5942bbd9e12e2c78b761a0637f0fc83e0e9dd0` |
| `start.sh` | `22e52418bfdcd8cce77f8bc5fcf8722cc684cf4e56aae8f2cea89c7004ba053c` |
| `railway.json` | `06e4d3dd7c940ca78ea601ddcef421d3bc293624f2c3ae50e4c480ce48633449` |

The wrapper passes `BYTEBASE_EXTERNAL_URL` to Bytebase through
`--external-url`. Documentation treats it only as the canonical public HTTPS
address; it makes no integration-specific behavior claim.

## Future Runtime Update Boundary

This retrofit does not authorize a Bytebase version update. A later runtime
proposal must separately freeze the target image, release and security
evidence, migration path, test credentials by type, spend/cleanup work order,
and exact recovery state.

Before any update:

1. Take a stopped Postgres backup from the `3.19.1` state.
2. Prove restore into an isolated database.
3. Test current to target, recovery from restored current state, and target
   again from that restored baseline.
4. Verify health, login, roles, representative metadata, logs, and a clean
   consumer deploy.

Never start `3.19.1` against metadata migrated by a newer Bytebase release.
Rollback requires restoring the pre-update database and starting the matching
`3.19.1` wrapper.
