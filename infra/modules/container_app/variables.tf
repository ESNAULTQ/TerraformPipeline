variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "name" { type = string }
variable "container_app_environment_id" { type = string }

variable "image" { type = string }
variable "acr_login_server" { type = string }
variable "acr_username" { type = string }

variable "acr_password" {
  type      = string
  sensitive = true
}

variable "azure_storage_connection_string" {
  type      = string
  sensitive = true
}

variable "azure_container_name" { type = string }

variable "postgres_host" { type = string }
variable "postgres_port" { type = number }
variable "postgres_db" { type = string }
variable "postgres_user" { type = string }

variable "postgres_password" {
  type      = string
  sensitive = true
}

variable "postgres_ssl_mode" { type = string }

variable "start_date" { type = string }
variable "end_date" { type = string }
