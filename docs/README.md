# Bytebase Documentation

This directory documents the Bytebase `3.19.1` Railway wrapper.

## Operator Documentation

- [Environment variables](environment-variables.md): classifications, sources,
  and secret-handling rules.
- [Operations](operations.md): boot, logs, restart, stopped backup/restore,
  updates, and recovery boundaries.
- [Support](support.md): supported scope, upstream scope, and safe issue intake.

## Packaging and Review Records

- [Build notes](build-notes.md): published baseline, retrofit scope, protected
  runtime contract, and future update boundary.
- [Marketplace overview](marketplace-overview.md): listing copy and guardrails.
- [QA checklist](qa-checklist.md): repository-retrofit release checks.
- [Template inventory](template-inventory.md): service, runtime, variable, and
  product-kit inventory.

Repository-level governance and product-kit files:

- [`CHANGELOG.md`](../CHANGELOG.md)
- [`CODE_OF_CONDUCT.md`](../CODE_OF_CONDUCT.md)
- [`CONTRIBUTING.md`](../CONTRIBUTING.md)
- [`LICENSE`](../LICENSE)
- [`NOTICE.md`](../NOTICE.md)
- [`SECURITY.md`](../SECURITY.md)
- [`TRADEMARKS.md`](../TRADEMARKS.md)
- [Asset provenance](../assets/README.md)
- [Issue forms](../.github/ISSUE_TEMPLATE)
- [Label definitions](../.github/labels.yml)

The runtime contract remains `bytebase/bytebase:3.19.1`. None of these
documents claims compatibility with a newer Bytebase release.
