# ========= Config =========
ENV   ?= dev
STACK := stacks/platform
BACKEND := backend-$(ENV).hcl                  # <-- only the filename
BACKEND_PATH := $(STACK)/$(BACKEND)            # full path for checks/messages

# ========= Targets =========
.PHONY: help init init-local plan apply migrate-backend first-run bootstrap check-backend set-sub print-backend clean-lock

init: check-backend
	terraform -chdir=$(STACK) init -reconfigure -backend-config=$(BACKEND)

init-local:
	terraform -chdir=$(STACK) init -backend=false

plan:
	terraform -chdir=$(STACK) plan -var-file=../../environments/$(ENV).tfvars

apply:
	terraform -chdir=$(STACK) apply -auto-approve -var-file=../../environments/$(ENV).tfvars

migrate-backend: check-backend
	terraform -chdir=$(STACK) init -migrate-state  -backend-config=$(BACKEND)

first-run: init-local plan apply
	@echo ""
	@echo "First run complete. Now create and fill $(BACKEND_PATH) with:"
	@echo "  resource_group_name  = \"<rg>\""
	@echo "  storage_account_name = \"<sa>\""
	@echo "  container_name       = \"<tfstate-$(ENV)>\"   # or \"tfstate\""
	@echo "  key                  = \"bootstrap/$(ENV).tfstate\""
	@echo "Then run: make migrate-backend ENV=$(ENV)"
	@echo ""

bootstrap: first-run migrate-backend
	@echo "Bootstrap finished for ENV=$(ENV). You are now on remote backend."

check-backend:
	@test -f $(BACKEND_PATH) || (echo "Missing backend file: $(BACKEND_PATH). For first run use: 'make first-run' and then create it."; exit 1)

set-sub:
	@test -n "$(SUB)" || (echo "Usage: make set-sub SUB=<subscription-id-or-name>"; exit 1)
	az account set --subscription "$(SUB)"

print-backend:
	@echo "$(BACKEND_PATH)"

clean-lock:
	rm -f $(STACK)/.terraform.lock.hcl
