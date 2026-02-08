data "azurerm_client_config" "current" {}

resource "azurerm_user_assigned_identity" "app" {
  name                = "id-${var.project_name}-${var.environment}-007"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = var.tags
}

/*resource "azurerm_container_app_environment" "main" {
  name                = "cae-${var.project_name}-${var.environment}-007"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = var.tags
}*/


data "azurerm_container_app_environment" "cae_02" {
  name                = "env-javier"
  resource_group_name = "rg-javierhuaman"
}


resource "azurerm_container_app" "app" {
  name = "ca-${var.project_name}-${var.environment}-007"
  #container_app_environment_id = azurerm_container_app_environment.main.id
  container_app_environment_id = data.azurerm_container_app_environment.cae_02.id
  resource_group_name          = azurerm_resource_group.main.name
  revision_mode                = "Single"

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.app.id]
  }

  template {
    min_replicas = 0
    max_replicas = 1

    container {
      name   = "app"
      image  = var.docker_image
      cpu    = 0.25
      memory = "0.5Gi"

      env {
        name  = "PORT"
        value = "3000"
      }

      dynamic "env" {
        for_each = var.enable_keyvault ? [1] : []
        content {
          name  = "KEY_VAULT_NAME"
          value = azurerm_key_vault.main[0].name
        }
      }

      dynamic "env" {
        for_each = var.enable_keyvault ? [1] : []
        content {
          name  = "AZURE_CLIENT_ID"
          value = azurerm_user_assigned_identity.app.client_id
        }
      }
    }
  }

  ingress {
    external_enabled = true
    target_port      = 3000

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  tags = var.tags

  depends_on = [
    azurerm_role_assignment.app_secrets
  ]
}
