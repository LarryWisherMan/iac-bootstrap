# Tasks for bootstrap

Bootstrap repo provisions base state storage and secrets in Azure.
Also contains starter modules for consistent naming, tagging, and state.

---

## 1. Repo Setup
- [ ] Initialize repo with README, LICENSE, .gitignore
- [ ] Add devcontainer (`.devcontainer/devcontainer.json`)
- [ ] Add Makefile (tf init/plan/apply, lint)
- [ ] Add lint configs (tflint, terraform-docs)
- [ ] Add GitHub Actions workflow (plan on PR, apply on main with approval)
- [ ] Add `TASKS.md` checklist

---

## 2. Modules
- [ ] `naming`
- [ ] `tags`
- [ ] `state_backend`
- [ ] `key_vault`
- [ ] *(opt)* `diagnostics`, `rbac_assignments`
- [ ] Document inputs/outputs for each module
- [ ] Add examples

---

## 3. Stacks
- [ ] `stacks/platform-dev` → provisions RG, SA+containers, KV
- [ ] Outputs backend config + KV URI

---

## 4. Versioning
- [ ] Tag initial release `v0.1.0`
- [ ] Pin provider versions
- [ ] Commit `.terraform.lock.hcl`

---

## 5. Documentation
- [ ] README with purpose + usage
- [ ] CHANGELOG.md
- [ ] Reference `GOVERNANCE.md` for branching and envs
