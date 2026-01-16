data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "storage" {
  source              = "./modules/storage"
  resource_group_name = var.resource_group_name
  location            = var.location

  storage_prefix      = var.storage_prefix
  container_raw       = var.storage_container_raw
  container_processed = var.storage_container_processed
}

module "log_analytics" {
  source              = "./modules/log_analytics"
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = var.law_name
}

module "containerapps_env" {
  source                     = "./modules/containerapps_env"
  resource_group_name        = var.resource_group_name
  location                   = var.location
  name                       = var.cae_name
  log_analytics_workspace_id = module.log_analytics.id
}

module "postgres" {
  count  = var.enable_postgres ? 1 : 0
  source = "./modules/postgres_citus"

  resource_group_name = var.resource_group_name
  location            = var.location

  name                 = var.pg_cluster_name
  admin_user           = var.postgres_admin_user
  admin_password       = var.postgres_admin_password
  allow_azure_services = true
  my_public_ip         = var.my_public_ip
}


module "acr" {
  source              = "./modules/acr"
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = var.acr_name
}

module "container_app" {
  source = "./modules/container_app"

  resource_group_name          = var.resource_group_name
  location                     = var.location
  name                         = var.container_app_name
  container_app_environment_id = module.containerapps_env.id

  image            = "${module.acr.login_server}/nyc-taxi-pipeline:latest"
  acr_login_server = module.acr.login_server
  acr_username     = var.acr_username
  acr_password     = var.acr_password

  azure_storage_connection_string = var.azure_storage_connection_string
  azure_container_name            = var.azure_container_name

  postgres_host     = var.postgres_host
  postgres_port     = var.postgres_port
  postgres_db       = var.postgres_db
  postgres_user     = var.postgres_user
  postgres_password = var.postgres_admin_password
  postgres_ssl_mode = var.postgres_ssl_mode

  start_date = var.start_date
  end_date   = var.end_date
}
