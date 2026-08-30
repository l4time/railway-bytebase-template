# Bytebase Repository Release Checklist

Status: repository-only product-kit retrofit for an already-published,
monitored `3.19.1` template. Runtime/version changes and new Railway resources
are outside this checklist.

## Scope and Runtime Integrity

- [ ] Confirm only approved repository product-kit files changed.
- [ ] Confirm `Dockerfile`, `start.sh`, and `railway.json` match their recorded
  pre-retrofit SHA-256 hashes.
- [ ] Confirm the image remains `bytebase/bytebase:3.19.1`.
- [ ] Confirm no service, topology, variable, health path, domain, Railway
  resource, or public template mutation occurred.
- [ ] Confirm no compatibility claim is made for a later Bytebase release.

## Documentation

- [ ] Root heading is `Bytebase`; no heading uses the removed suffix.
- [ ] Direct deploy path, two-service architecture, and first-login sequence are
  present.
- [ ] Variables are classified as required/optional and secret/non-secret.
- [ ] `BYTEBASE_EXTERNAL_URL` is described only as the canonical public HTTPS
  address passed through `--external-url`.
- [ ] Boot, logs, restart, stopped backup, isolated restore, update, and
  no-downgrade recovery guidance are present.
- [ ] Troubleshooting, support ownership, edition boundary, and known limits
  are explicit.
- [ ] Relative Markdown links resolve.

## Intake, Security, and Legal

- [ ] Bug and configuration forms parse and request template code, wrapper
  revision, Bytebase version, deploy date, and Railway service list.
- [ ] Forms require no-secrets acknowledgement and do not request variable
  values, project IDs, or raw logs.
- [ ] Labels cover S0 security/data, S1 deploy, S2 docs/setup, S3
  enhancement/upstream, template bugs, and user configuration.
- [ ] `SECURITY.md`, wrapper `LICENSE`, upstream `NOTICE.md`, and
  `TRADEMARKS.md` distinguish wrapper ownership from Bytebase.
- [ ] GitHub private vulnerability reporting is verified as enabled on the
  external repository before publishing this repository update; the presence
  of local files or a contact link is not proof that the feature is enabled.
- [ ] `assets/README.md` records that no screenshots or promotional assets are
  present and defines provenance requirements.

## Changelog and Release

- [ ] Changelog records the known public baseline commit and tree, protected
  wrapper runtime, pinned image, manual update strategy, rollback procedure,
  and no-downgrade rule.
- [ ] Documentation inventory includes all product-kit files.
- [ ] YAML parsing, required-path, link, secret-pattern, and whitespace checks
  pass.
- [ ] External publication, if separately authorized, contains repository files
  only and preserves protected runtime bytes.

## Runtime Retest Trigger

A new Railway proof is not required for this documentation-only retrofit. Stop
and open a separate runtime work order if any protected runtime byte, image,
service, topology, variable wiring, health configuration, or deployed resource
would change.
