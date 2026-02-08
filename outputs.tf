output "resource_group_name" {
  description = "Nombre del Resource Group"
  value       = azurerm_resource_group.main.name
}

output "container_app_url" {
  description = "URL de la aplicacion"
  value       = "https://${azurerm_container_app.app.ingress[0].fqdn}"
}

output "endpoints" {
  description = "Todos los endpoints disponibles"
  value = {
    root   = "https://${azurerm_container_app.app.ingress[0].fqdn}/"
    hello  = "https://${azurerm_container_app.app.ingress[0].fqdn}/hello"
    health = "https://${azurerm_container_app.app.ingress[0].fqdn}/health"
  }
}

output "keyvault_name" {
  description = "Nombre del Key Vault"
  value       = var.enable_keyvault ? azurerm_key_vault.main[0].name : "No habilitado"
}

output "identity_client_id" {
  description = "Client ID de la Managed Identity"
  value       = azurerm_user_assigned_identity.app.client_id
}
