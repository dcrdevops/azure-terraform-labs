resource "azurerm_resource_group" "rg" {
  name = "rg-lab6-pipeline"
  location = "eastus"

  tags = {
    lab = "lab6"
    managed_by = "github-actions"
  }
}