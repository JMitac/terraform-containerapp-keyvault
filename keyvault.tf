resource "azurerm_key_vault" "main" {
  count = var.enable_keyvault ? 1 : 0

  name                          = "kv-${var.project_name}-${var.environment}"
  location                      = azurerm_resource_group.main.location
  resource_group_name           = azurerm_resource_group.main.name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = "standard"
  enabled_for_disk_encryption   = false
  soft_delete_retention_days    = 7
  purge_protection_enabled      = false
  public_network_access_enabled = true
  rbac_authorization_enabled    = true
  tags                          = var.tags
}

resource "azurerm_key_vault_secret" "app_message" {
  count = var.enable_keyvault ? 1 : 0

  name         = "app-message"
  value        = var.app_secret_message
  key_vault_id = azurerm_key_vault.main[0].id

  depends_on = [azurerm_role_assignment.admin_secrets]
}

resource "azurerm_role_assignment" "admin_secrets" {
  count = var.enable_keyvault ? 1 : 0

  scope                = azurerm_key_vault.main[0].id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
}

resource "azurerm_role_assignment" "app_secrets" {
  count = var.enable_keyvault ? 1 : 0

  scope                = azurerm_key_vault.main[0].id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.app.principal_id
}
