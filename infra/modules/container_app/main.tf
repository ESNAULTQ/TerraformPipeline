resource "azurerm_container_app" "this" {
  name                         = var.name
  resource_group_name          = var.resource_group_name
  container_app_environment_id = var.container_app_environment_id
  revision_mode                = "Single"

  registry {
    server               = var.acr_login_server
    username             = var.acr_username
    password_secret_name = "acr-password"
  }

  secret {
    name  = "acr-password"
    value = var.acr_password
  }

  secret {
    name  = "storage-conn"
    value = var.azure_storage_connection_string
  }

  secret {
    name  = "pg-password"
    value = var.postgres_password
  }

  template {
    min_replicas = 0
    max_replicas = 1

    container {
      name   = "pipeline"
      image  = var.image
      cpu    = 0.5
      memory = "1Gi"

      env {
        name  = "AZURE_CONTAINER_NAME"
        value = var.azure_container_name
      }

      env {
        name  = "POSTGRES_HOST"
        value = var.postgres_host
      }

      env {
        name  = "POSTGRES_PORT"
        value = tostring(var.postgres_port)
      }

      env {
        name  = "POSTGRES_DB"
        value = var.postgres_db
      }

      env {
        name  = "POSTGRES_USER"
        value = var.postgres_user
      }

      env {
        name  = "POSTGRES_SSL_MODE"
        value = var.postgres_ssl_mode
      }

      env {
        name  = "START_DATE"
        value = var.start_date
      }

      env {
        name  = "END_DATE"
        value = var.end_date
      }

      env {
        name        = "AZURE_STORAGE_CONNECTION_STRING"
        secret_name = "storage-conn"
      }

      env {
        name        = "POSTGRES_PASSWORD"
        secret_name = "pg-password"
      }
    }
  }
}
