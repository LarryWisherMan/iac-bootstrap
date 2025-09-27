terraform {
  required_version = ">= 1.9.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 3.116" }
  }
  backend "azurerm" {
    resource_group_name  = ""
    storage_account_name = ""
    container_name       = "" # or "tfstate" if use_single_container=true
    key                  = ""
    use_azuread_auth     = ""
  }
}
provider "azurerm" {
  features {}
}
