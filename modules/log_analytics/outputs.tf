output "workspace_id" {
  value       = azurerm_log_analytics_workspace.workspace.id
  description = "The ID of the Log Analytics Workspace"
}

output "workspace_name" {
  value       = azurerm_log_analytics_workspace.workspace.name
  description = "The Name of the Log Analytics Workspace"
}
