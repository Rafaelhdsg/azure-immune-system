output "resource_group_name" {
  description = "Name of the Resource Group where AIS management resources are deployed."
  value       = azurerm_resource_group.ais_mgmt.name
}

output "log_analytics_workspace_id" {
  description = "ID of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.ais_logs.id
}

output "storage_account_name" {
  description = "Name of the Storage Account for logs."
  value       = azurerm_storage_account.ais_logs_storage.name
}
