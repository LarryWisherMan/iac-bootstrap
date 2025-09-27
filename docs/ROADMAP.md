# Build Roadmap

A high-level to-do list for building the lab using GitOps.

---

## Phase 0 — Foundations
- [ ] Decide naming tokens: `org`, `system`, `env`, `location`
- [ ] Document branch model, versioning, environments → `GOVERNANCE.md`

## Phase 1 — Bootstrap (GitHub: `bootstrap`)
- [ ] Implement starter modules: naming, tags, state_backend, key_vault
- [ ] Create platform resources (RG, SA+containers, KV)
- [ ] Run for `dev` → produce backend outputs + KV URI

## Phase 2 — Azure DevOps IaC (GitHub: `ado-iac`)
- [ ] Provision ADO Project `Platform`
- [ ] Create repos: pipeline-templates, template-iac-repo, tf-modules, ansible-common, images, stacks-onprem
- [ ] Create envs: `onprem-dev/test/prod`
- [ ] Create variable groups: `vars-proxmox-dev/test/prod`
- [ ] Apply branch policies

## Phase 3 — Pipelines (ADO: `pipeline-templates`)
- [ ] Create reusable templates for terraform/ci, terraform/cd, ansible/run, packer/ci
- [ ] Add version pin check
- [ ] Tag `v1.0.0`

## Phase 4 — Repo Template (ADO: `template-iac-repo`)
- [ ] Add devcontainer + Makefile.shared
- [ ] Add lint configs (tflint, ansible-lint, yamllint, terraform-docs)
- [ ] Add scaffold layout: terraform/, ansible/, pipelines/
- [ ] Pipeline references `pipeline-templates@tag`

## Phase 5 — Building blocks
- [ ] `tf-modules`: create pve-vm-cloudinit, dns-record, etc. → tag `v0.1.0`
- [ ] `ansible-common`: create base, ssh, ado-agent roles → tag `v0.1.0`
- [ ] `images`: create Ubuntu Packer template → tag + publish

## Phase 6 — First stack (ADO: `stacks-onprem`)
- [ ] Configure backend to use bootstrap SA/container
- [ ] Add tfvars per env (dev/test/prod)
- [ ] Reference modules by tag
- [ ] Wire Ansible inventory + playbooks
- [ ] Pipeline → plan on PR, gated apply on merge

## Phase 7 — Guardrails
- [ ] Add nightly drift detection (plan-only)
- [ ] Publish plan artifacts on PRs
- [ ] Tag prod releases (`onprem-YYYYMMDD.N`)

## Phase 8 — Cloud expansion (later)
- [ ] Add `Cloud-Foundation` project
- [ ] Add Azure modules (rg, kv, networking, landing zone)
- [ ] Scaffold `stacks-cloud` repo
