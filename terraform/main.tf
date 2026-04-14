# ---------------------------------------------------------------------------
# Data sources
# ---------------------------------------------------------------------------

data "azurerm_client_config" "current" {}
data "azurerm_subscription" "current" {}

# ---------------------------------------------------------------------------
# Resource Group
# ---------------------------------------------------------------------------

resource "azurerm_resource_group" "main" {
  name     = "rg-${var.environment_name}"
  location = var.location
}

# ---------------------------------------------------------------------------
# Stable unique suffix
# ---------------------------------------------------------------------------

resource "random_string" "suffix" {
  length  = 13
  special = false
  upper   = false

  keepers = {
    resource_group_id = azurerm_resource_group.main.id
    environment_name  = var.environment_name
  }
}

# ---------------------------------------------------------------------------
# Locals — resource names
# ---------------------------------------------------------------------------

locals {
  unique_suffix       = random_string.suffix.result
  agent_name          = "sre-agent-${local.unique_suffix}"
  log_analytics_name  = "law-${local.unique_suffix}"
  app_insights_name   = "appi-${local.unique_suffix}"
  identity_name       = "id-sre-${local.unique_suffix}"

  # SRE Agent Administrator built-in role ID
  sre_agent_admin_role_id = "e79298df-d852-4c6d-84f9-5d13249d1e55"
}
