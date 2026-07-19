output "container_app_url" {
  value       = azurerm_container_app.container_app.ingress[0].fqdn
  description = "The FQDN of the Container App"
}

output "container_app_id" {
  value       = azurerm_container_app.container_app.id
  description = "The ID of the Container App"
}

output "environment_id" {
  value       = azurerm_container_app_environment.environment.id
  description = "The ID of the Container App Environment"
}

output "custom_domain_verification_id" {
  value       = azurerm_container_app.container_app.custom_domain_verification_id
  description = "The verification ID for the custom domain"
}

