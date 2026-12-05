locals {
  domain = "praganenterprises.in"
}

data "azurerm_subscription" "currnt" {}

resource "azurerm_resource_group" "rg" {
  name     = "rg-sre-test"
  location = "eastus"
}

resource "azuread_group" "sre" {
  display_name     = "SRE"
  security_enabled = true
}

resource "azuread_user" "infra_dev" {
  user_principal_name   = "infra_dev@${local.domain}"
  display_name          = "Infra Dev"
  password              = var.user_password
  force_password_change = true
}

resource "azuread_user" "app_dev" {
  user_principal_name   = "app_dev@${local.domain}"
  display_name          = "App Dev"
  password              = var.user_password
  force_password_change = true
}

resource "azuread_group_member" "infra_dev" {
  group_object_id  = azuread_group.sre.object_id
  member_object_id = azuread_user.infra_dev.object_id
}

resource "azuread_group_member" "app_dev" {
  group_object_id  = azuread_group.sre.object_id
  member_object_id = azuread_user.app_dev.object_id
}

resource "azurerm_role_assignment" "sre_reader" {
  scope                = data.azurerm_subscription.currnt.id
  role_definition_name = "Reader"
  principal_id         = azuread_group.sre.object_id
}