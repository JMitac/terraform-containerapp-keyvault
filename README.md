# 🏗️ Terraform - Azure Container App + Key Vault

Infraestructura como código (Terraform) para desplegar una ☁️ Azure Container App con integración a 🔐 Azure Key Vault mediante Managed Identity. Incluye Resource Group, Identity, Key Vault con RBAC y role assignments.

## 📋 Requisitos

- 🔧 [Terraform](https://www.terraform.io/) >= 1.0.0
- ☁️ [Azure CLI](https://docs.microsoft.com/cli/azure/) autenticado
- 📦 Una suscripción de Azure activa

## 📁 Estructura de Archivos

| Archivo | Descripción |
|---|---|
| `provider.tf` | Configuración del provider Azure y versión de Terraform |
| `variables.tf` | Declaración de variables de entrada |
| `terraform.tfvars` | Valores de las variables (no se sube al repo) |
| `resource_group.tf` | Resource Group |
| `main.tf` | User Assigned Identity, Container App Environment y Container App |
| `keyvault.tf` | Key Vault, secretos y role assignments (RBAC) |
| `outputs.tf` | Outputs del despliegue (URL, endpoints, etc.) |

## ⚡ Comandos

### 1. Autenticarse en Azure

```bash
az login
```

### 2. Configurar variables

Crear el archivo `terraform.tfvars`:

```hcl
subscription_id    = "tu-subscription-id"
docker_image       = "jmitac19/app-node-terraform-example:v3.0"
project_name       = "jmitac"
environment        = "dev"
enable_keyvault    = true
app_secret_message = "Mensaje desde Azure Key Vault"
```

### 3. Inicializar Terraform

```bash
terraform init
```

### 4. Validar la configuración

```bash
terraform validate
```

### 5. Ver el plan de ejecución

```bash
terraform plan
```

### 6. Aplicar los cambios

```bash
terraform apply
```

### 7. Ver los outputs

```bash
terraform output
```

### 8. Destruir la infraestructura

```bash
terraform destroy
```

## 🔐 Variables

| Variable | Tipo | Requerida | Descripción |
|---|---|---|---|
| `subscription_id` | string | ✅ | Azure Subscription ID |
| `docker_image` | string | ✅ | Imagen Docker (usuario/imagen:tag) |
| `location` | string | ❌ | Región de Azure (default: `eastus2`) |
| `project_name` | string | ❌ | Nombre del proyecto (default: `jmitac`) |
| `environment` | string | ❌ | Ambiente: dev, staging, prod (default: `dev`) |
| `enable_keyvault` | bool | ❌ | Habilitar Key Vault (default: `true`) |
| `app_secret_message` | string | ❌ | Secreto para /hello (default: `Mensaje desde Azure Key Vault`) |

## 📤 Outputs

| Output | Descripción |
|---|---|
| `resource_group_name` | Nombre del Resource Group creado |
| `container_app_url` | URL pública de la aplicación |
| `endpoints` | Todos los endpoints disponibles (/, /hello, /health) |
| `keyvault_name` | Nombre del Key Vault |
| `identity_client_id` | Client ID de la Managed Identity |

## 🔗 Repositorio de la App

La aplicación Node.js + Express desplegada por esta infraestructura se encuentra en:
[app-express-keyvault-example](https://github.com/JMitac/app-express-keyvault-example)
