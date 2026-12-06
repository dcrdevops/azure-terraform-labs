terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "rufustfstat17108"
    container_name       = "tfstate"
    key                  = "lab6-dev.tfstate"

  }
}