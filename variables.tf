variable "subscription_id" {
  description = "Tu Azure Subscription ID"
  type        = string
}

variable "docker_image" {
  description = "Imagen de Docker Hub (usuario/imagen:tag)"
  type        = string
}

variable "location" {
  description = "Region de Azure"
  type        = string
  default     = "eastus2"
}

variable "project_name" {
  description = "Nombre del proyecto (usado en nombres de recursos)"
  type        = string
  default     = "jmitac"
}

variable "environment" {
  description = "Ambiente (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "enable_keyvault" {
  description = "Habilitar Key Vault para secretos"
  type        = bool
  default     = true
}

variable "app_secret_message" {
  description = "Mensaje secreto para el endpoint /hello"
  type        = string
  default     = "Mensaje desde Azure Key Vault"
  sensitive   = true
}

variable "tags" {
  description = "Tags para los recursos"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "PROYECTO-FINAL"
    ManagedBy   = "Terraform"
  }
}
