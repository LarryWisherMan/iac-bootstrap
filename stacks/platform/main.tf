#####################
# Variables
#####################
variable "org" { type = string }
variable "system" { type = string }
variable "env" { type = string } # dev|test|prod
variable "location" { type = string }
variable "owner_email" { type = string }
# choose one pattern: separate containers, or single container + different keys
variable "use_single_container" {
  type    = bool
  default = false
}

#####################
# Locals (naming/tags)
#####################
locals {
  rg_name = "${var.org}-${var.system}-${var.env}-rg"
  # storage account: 3-24 lower alnum
  sa_name = substr(replace(lower("${var.org}${var.system}${var.env}tfstate"), "/[^a-z0-9]/", ""), 0, 24)
  kv_name = replace(lower("${var.org}-${var.system}-${var.env}-kv"), "-", "")
  tags = {
    org          = var.org
    system       = var.system
    env          = var.env
    owner        = var.owner_email
    cost_center  = "lab"
    compliance   = var.env == "prod" ? "prod" : "non-prod"
    "managed-by" = "terraform"
  }
}

#####################
# Resources
#####################
resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
  tags     = local.tags
}

resource "azurerm_storage_account" "sa" {
  name                            = local.sa_name
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  tags                            = local.tags
}

# Option A: separate containers per env (default)
resource "azurerm_storage_container" "tfstate_env" {
  count                 = var.use_single_container ? 0 : 1
  name                  = "tfstate-${var.env}"
  storage_account_name  = azurerm_storage_account.sa.name
  container_access_type = "private"
}

# Option B: single container for all envs (set use_single_container=true)
resource "azurerm_storage_container" "tfstate_single" {
  count                 = var.use_single_container ? 1 : 0
  name                  = "tfstate"
  storage_account_name  = azurerm_storage_account.sa.name
  container_access_type = "private"
}

data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  name                       = local.kv_name
  resource_group_name        = azurerm_resource_group.rg.name
  location                   = var.location
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  purge_protection_enabled   = true
  soft_delete_retention_days = 90
  tags                       = local.tags
}

#####################
# Outputs
#####################
output "resource_group" { value = azurerm_resource_group.rg.name }
output "storage_account" { value = azurerm_storage_account.sa.name }
output "tfstate_container" {
  value = var.use_single_container ? azurerm_storage_container.tfstate_single[0].name : azurerm_storage_container.tfstate_env[0].name
}
output "key_vault_uri" { value = azurerm_key_vault.kv.vault_uri }
