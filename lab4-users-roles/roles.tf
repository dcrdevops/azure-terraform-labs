resource "azurerm_role_definition" "storage_writer" {
  name        = "Custom-Storage-Writer"
  scope       = data.azurerm_subscription.currnt.id
  description = "Create Storage accounts and upload blobs"


  permissions {
    actions = [
      "Microsoft.Storage/storageAccounts/read",
      "Microsoft.Storage/storageAccounts/write",
      "Microsoft.Storage/storageAccounts/blobServices/containers/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/write",
      "Microsoft.Storage/storageAccounts/blobServices/read",
      "Microsoft.Storage/storageAccounts/blobServices/write",    # write blob service settings (portal sets these on create)
      "Microsoft.Storage/storageAccounts/fileServices/read",     # read file service settings
      "Microsoft.Storage/storageAccounts/fileServices/write",    # write file service settings (portal sets these on create)
      "Microsoft.Resources/deployments/read",
      "Microsoft.Resources/deployments/write",
      "Microsoft.Resources/deployments/validate/action",
    ]

    data_actions = [
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/write",
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/add/action",
    ]

    not_actions      = []
    not_data_actions = []

  }

  assignable_scopes = [data.azurerm_subscription.currnt.id]
}

resource "azurerm_role_assignment" "sre_storage_writer" {
  scope              = data.azurerm_subscription.currnt.id
  role_definition_id = azurerm_role_definition.storage_writer.role_definition_resource_id
  principal_id       = azuread_group.sre.object_id

}