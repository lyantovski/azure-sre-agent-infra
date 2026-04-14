# User-assigned managed identity for the SRE Agent

resource "azurerm_user_assigned_identity" "sre" {
  name                = local.identity_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

# Subscription-scoped RBAC — allows the agent to read resources,
# query logs, and manage container apps.
resource "azurerm_role_assignment" "sre_subscription" {
  for_each = toset([
    "Reader",
    "Monitoring Reader",
    "Monitoring Contributor",
    "Log Analytics Reader",
    "Container Apps Contributor",
  ])

  scope                = data.azurerm_subscription.current.id
  role_definition_name = each.value
  principal_id         = azurerm_user_assigned_identity.sre.principal_id
}
