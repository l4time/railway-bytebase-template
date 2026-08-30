# Bytebase Marketplace Overview

Status: copy inventory for the already-published, monitored Bytebase template.
This repository-only product-kit retrofit does not edit the public listing.

## Current Listing Contract

| Field | Current contract |
|---|---|
| Public name | Bytebase |
| Deploy slug | `bytebase-on-railway` |
| Runtime | Pinned `bytebase/bytebase:3.19.1` wrapper |
| Services | Bytebase application plus Railway-native Postgres |
| Short description | Run Bytebase with a pinned image and Railway-native Postgres metadata storage. |
| Positioning | Private metadata database wiring, health checks, and clear first-run and recovery guidance. |

## Overview Copy

Bytebase is a database DevSecOps and change-management platform for teams
managing database changes, reviews, environments, and access workflows.

The template provides:

- A pinned Bytebase `3.19.1` image wrapper.
- Railway-native Postgres for Bytebase metadata.
- Private app-to-Postgres reference wiring with no public metadata proxy in the
  base topology.
- Public HTTP access to the Bytebase UI.
- A `/healthz` health check.
- First-login, backup, isolated restore, update, and target-database
  connectivity guidance.

After deployment, open the generated public URL, create the first account, and
confirm its workspace-owner or administrator access before inviting users or
connecting production databases. `BYTEBASE_EXTERNAL_URL` is the canonical
public HTTPS address passed to Bytebase through `--external-url`; no
integration-specific behavior is claimed by this template.

Target-database credentials, identity-provider secrets, Git tokens, and
integration keys are not collected by the base deployment. Configure optional
features only through upstream-documented paths using least privilege.

The template does not grant Bytebase Enterprise or other paid-tier
entitlements. Feature access follows the upstream edition, license, and terms.

## Copy Guardrails

- Do not claim compatibility beyond Bytebase `3.19.1`.
- Do not claim managed Bytebase support or universal production readiness.
- Do not imply optional integrations or paid features are preconfigured.
- Do not show target-database credentials, private hosts, customer data, or
  secret-bearing logs.
- Do not claim a screenshot or demo exists; the asset inventory explicitly
  records none.
- Do not describe this documentation-only retrofit as a new runtime proof,
  deploy, version update, or public listing change.
