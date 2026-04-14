# Microsoft.App/agents is a preview resource (2025-05-01-preview) not yet
# available in the azurerm provider, so azapi_resource is used instead.

resource "azapi_resource" "sre_agent" {
  type                      = "Microsoft.App/agents@2025-05-01-preview"
  name                      = local.agent_name
  location                  = azurerm_resource_group.main.location
  parent_id                 = azurerm_resource_group.main.id
  schema_validation_enabled = false

  tags = {
    "hidden-link: /app-insights-resource-id" = azurerm_application_insights.main.id
    "lab"                                     = "sre-agent-lab"
  }

  identity {
    type         = "SystemAssigned, UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.sre.id]
  }

  body = {
    properties = {
      knowledgeGraphConfiguration = {
        managedResources = [azurerm_resource_group.main.id]
        identity         = azurerm_user_assigned_identity.sre.id
      }
      actionConfiguration = {
        mode        = "autonomous"
        identity    = azurerm_user_assigned_identity.sre.id
        accessLevel = "Low"
      }
      mcpServers = []
      logConfiguration = {
        applicationInsightsConfiguration = {
          appId            = azurerm_application_insights.main.app_id
          connectionString = azurerm_application_insights.main.connection_string
        }
      }
    }
  }

  response_export_values = ["properties.agentEndpoint"]
}

# Grant the principal running terraform apply the SRE Agent Administrator role.
resource "azurerm_role_assignment" "sre_agent_admin" {
  scope              = azapi_resource.sre_agent.id
  role_definition_id = "/subscriptions/${data.azurerm_subscription.current.subscription_id}/providers/Microsoft.Authorization/roleDefinitions/${local.sre_agent_admin_role_id}"
  principal_id       = data.azurerm_client_config.current.object_id
}
