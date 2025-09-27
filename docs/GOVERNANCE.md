# Governance Guide

This repo follows a **GitOps-first workflow**.
All changes to infrastructure are driven by code, pull requests, and CI/CD pipelines.

---

## Branching strategy

- `main` → **prod**
- `env/test` → **test**
- `env/dev` → **dev**
- feature branches: `feat/*`, `fix/*`, `chore/*`

**Rules**
- No direct commits to `main` or `env/*` branches → **PR only**.
- CI must pass (lint + plan) before merge.
- Same commit SHA is promoted through `dev → test → prod`.
- Promotions are PRs:
  - `feature/*` → `env/dev`
  - `env/dev` → `env/test`
  - `env/test` → `main`

---

## Versioning policy

- **Reusable code** (Terraform modules, Ansible roles, pipeline templates, Packer images) → **SemVer tags** (`vMAJOR.MINOR.PATCH`).
  - Consumers must **pin versions**.
- **Stacks** (onprem, cloud) → no SemVer; release tags per prod deploy (`stackname-YYYYMMDD.N`).
- **Providers/tools** → pinned in `.terraform.lock.hcl` and devcontainer.

---

## Environments

- **dev**: sandbox for integration and quick feedback. May be smaller/cheaper.
- **test**: pre-prod validation, upgrade testing. Mirrors prod topology at smaller scale.
- **prod**: live infra. Strict approvals and change windows.

Each environment:
- Has its own **tfstate container/key**.
- Uses its own **variable group** and secrets (or Key Vault).
- Is applied by its **dedicated agent pool/environment**.

---

## Promotion

- Promotion = merging the same commit SHA across env branches.
- Plans are reviewed at each stage.
- Approvals:
  - dev → test: peer review
  - test → prod: owner/change board review

---

## Tagging

- Modules/Roles/Templates/Images → pinned tags
- Stacks → tag prod releases (`stack-env-YYYYMMDD.N`)
- Azure/Proxmox resources → standard tags:
  - `env`
  - `system`
  - `owner`
  - `managed-by=tf`
  - `compliance`
