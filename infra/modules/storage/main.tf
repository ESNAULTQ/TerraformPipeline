resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

locals {
  account_name = substr(
    replace(lower("${var.storage_prefix}${random_string.suffix.result}"), "/[^a-z0-9]/", ""),
    0,
    24
  )
}

resource "azurerm_storage_account" "this" {
  name                = local.account_name
  resource_group_name = var.resource_group_name
  location            = var.location

  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
}

resource "azurerm_storage_container" "raw" {
  name                  = var.container_raw
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = "private"
}

resource "azurerm_storage_container" "processed" {
  name                  = var.container_processed
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = "private"
}
