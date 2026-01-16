resource "azurerm_cosmosdb_postgresql_cluster" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  # ✅ Sur azurerm v4, "administrator_login" n'est pas attendu ici
  administrator_login_password = var.admin_password

  # Single-node demandé (node_count = 0)
  node_count = 0

  # Profil demandé : BurstableMemoryOptimized, 1 vCore, 32GB
  coordinator_server_edition      = "BurstableMemoryOptimized"
  coordinator_vcore_count         = 1
  coordinator_storage_quota_in_mb = 32768
}

resource "azurerm_cosmosdb_postgresql_firewall_rule" "allow_azure" {
  count      = var.allow_azure_services ? 1 : 0
  name       = "allow-azure-services"
  cluster_id = azurerm_cosmosdb_postgresql_cluster.this.id

  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

resource "azurerm_cosmosdb_postgresql_firewall_rule" "my_ip" {
  count      = var.my_public_ip == null ? 0 : 1
  name       = "allow-my-ip"
  cluster_id = azurerm_cosmosdb_postgresql_cluster.this.id

  start_ip_address = var.my_public_ip
  end_ip_address   = var.my_public_ip
}
