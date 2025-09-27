# Azure DevOps Project Structure

We use Azure DevOps projects to enforce boundaries between **platform code** and **workload stacks**.

---

## Current layout

### Project: `Platform`
- Shared repos:
  - `pipeline-templates` (CI/CD YAML templates)
  - `template-iac-repo` (scaffolding repo)
  - `tf-modules` (Terraform modules)
  - `ansible-common` (Ansible roles/collections)
  - `images` (Packer templates)
- Stacks:
  - `stacks-onprem` (Proxmox lab)

### Managed externally
- `bootstrap` (GitHub) → provisions base state/KV
- `ado-iac` (GitHub) → manages ADO org/project/repo config

---

## Scaling plan

- **Cloud-Foundation** project (later):
  - Azure landing zones, networking, identity, policies
  - Env separation: `cloud-dev/test/prod`

- **Workloads-<Team>** projects:
  - Created when teams onboard workloads
  - Each team/project has its own stacks, repos, approvals

- **Security/Compliance** project (optional):
  - Conformance checks, audits, policy pipelines

---

## Cross-project rules

- `pipeline-templates` repo is **consumed by all projects** (pinned by tag).
- Each project has its own **agent pools** and **variable groups**.
- Teams consume **tf-modules** and **ansible-common** repos by tag.
