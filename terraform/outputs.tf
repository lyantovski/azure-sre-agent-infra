output "azure_resource_group" {
  description = "Name of the resource group."
  value       = azurerm_resource_group.main.name
}

output "azure_location" {
  description = "Deployment location."
  value       = azurerm_resource_group.main.location
}

output "sre_agent_name" {
  description = "SRE Agent name."
  value       = azapi_resource.sre_agent.name
}

output "sre_agent_endpoint" {
  description = "SRE Agent endpoint."
  value       = azapi_resource.sre_agent.output.properties.agentEndpoint
}

output "agent_portal_url" {
  description = "SRE Agent portal URL."
  value       = "https://sre.azure.com"
}

output "log_analytics_workspace_id" {
  description = "Log Analytics Workspace resource ID."
  value       = azurerm_log_analytics_workspace.main.id
}

output "app_insights_connection_string" {
  description = "Application Insights connection string."
  value       = azurerm_application_insights.main.connection_string
  sensitive   = true
}
