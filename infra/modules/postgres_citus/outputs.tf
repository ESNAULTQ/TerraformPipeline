output "cluster_id" {
  description = "ID du cluster Cosmos DB for PostgreSQL"
  value       = azurerm_cosmosdb_postgresql_cluster.this.id
}

output "cluster_name" {
  description = "Nom du cluster Cosmos DB for PostgreSQL"
  value       = azurerm_cosmosdb_postgresql_cluster.this.name
}

output "resource_group_name" {
  description = "RG du cluster Cosmos DB for PostgreSQL"
  value       = var.resource_group_name
}
