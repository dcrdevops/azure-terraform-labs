resource "azurerm_resource_group" "rg" {
    name = "rg-lab5-dev"
    location = "eastus"

    tags = {
      lab = "lab5"
      managed_by = "terraform"
    }
}
