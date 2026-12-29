# Read by the pipeline after apply: what to deploy to, and where to check /health.
output "app_name" {
  description = "Web app name."
  value       = azurerm_linux_web_app.api.name
}

output "app_url" {
  description = "Base URL of the API."
  value       = "https://${azurerm_linux_web_app.api.default_hostname}"
}
