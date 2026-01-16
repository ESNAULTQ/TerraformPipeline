output "resource_group_name" {
  value = var.resource_group_name
}

output "storage_account_name" {
  value = module.storage.account_name
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "postgres_cluster_id" {
  description = "ID du cluster Postgres (null si désactivé)"
  value       = var.enable_postgres ? module.postgres[0].cluster_id : null
}

output "postgres_cluster_name" {
  description = "Nom du cluster Postgres (null si désactivé)"
  value       = var.enable_postgres ? module.postgres[0].cluster_name : null
}

output "postgres_resource_group_name" {
  description = "Resource Group du cluster Postgres (null si désactivé)"
  value       = var.enable_postgres ? module.postgres[0].resource_group_name : null
}





