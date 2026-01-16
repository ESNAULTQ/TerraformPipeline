variable "project_name" {
  type        = string
  default     = "TerraformPipeline"
  description = "Nom du projet (naming des ressources)"
}

variable "environment" {
  type        = string
  default     = "devterra"
  description = "Nom de l'environnement"
}

variable "location" {
  type        = string
  default     = "francecentral"
  description = "Région Azure (obligatoire: francecentral)"
}

variable "start_date" {
  type        = string
  default     = "2023-01"
  description = "Début ingestion (YYYY-MM)"
}

variable "end_date" {
  type        = string
  default     = "2023-02"
  description = "Fin ingestion (YYYY-MM)"
}

variable "postgres_admin_user" {
  type        = string
  default     = "pgadmin"
  description = "Utilisateur admin PostgreSQL"
}

variable "postgres_admin_password" {
  type        = string
  sensitive   = true
  description = "Mot de passe admin PostgreSQL (secret)"
}

variable "my_public_ip" {
  type        = string
  default     = null
  description = "Optionnel: ton IP publique x.x.x.x pour autoriser psql depuis ton PC"
}

variable "subscription_id" {
  type        = string
  description = "Azure Subscription ID used by the azurerm provider"
}

variable "resource_group_name" {
  type        = string
  description = "Nom du Resource Group existant à réutiliser"
}

variable "enable_postgres" {
  type        = bool
  default     = false
  description = "Active/désactive la création du cluster Postgres (Option B: false au départ)"
}

variable "storage_prefix" {
  type = string
}

variable "storage_container_raw" {
  type = string
}

variable "storage_container_processed" {
  type = string
}

variable "law_name" {
  type = string
}

variable "cae_name" {
  type = string
}

variable "pg_cluster_name" {
  type = string
}

variable "acr_name" {
  type = string
}

# --- ACR credentials (admin user) ---
variable "acr_username" {
  type        = string
  description = "ACR admin username"
}

variable "acr_password" {
  type        = string
  sensitive   = true
  description = "ACR admin password"
}

# --- Storage connection (for app) ---
variable "azure_storage_connection_string" {
  type        = string
  sensitive   = true
  description = "Azure Storage connection string for the app"
}

variable "azure_container_name" {
  type        = string
  description = "Blob container name used by the app (raw/processed)"
}

# --- Container App runtime params ---
variable "container_app_name" {
  type        = string
  description = "Azure Container App name"
}

variable "postgres_ssl_mode" {
  type        = string
  default     = "require"
  description = "Postgres SSL mode"
}

# Connexion Postgres pour l'app
variable "postgres_host" { type = string }
variable "postgres_port" {
  type    = number
  default = 5432
}

variable "postgres_db" {
  type    = string
  default = "citus"
}

variable "postgres_user" { type = string }
