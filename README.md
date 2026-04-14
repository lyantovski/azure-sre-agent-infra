# terraform-just-sre

Minimal Terraform configuration that provisions **only** the SRE Agent and its required supporting resources — no sample application (Grubify), no Container Registry, no alert rules.

## Resources created

| Resource | Description |
|----------|-------------|
| `azurerm_resource_group` | Resource group for all resources |
| `azurerm_log_analytics_workspace` | Backend for Application Insights |
| `azurerm_application_insights` | Telemetry sink wired to the SRE Agent |
| `azurerm_user_assigned_identity` | Managed identity used by the SRE Agent |
| `azurerm_role_assignment` ×5 | Subscription-scoped roles: Reader, Monitoring Reader, Monitoring Contributor, Log Analytics Reader, Container Apps Contributor |
| `azapi_resource` (Microsoft.App/agents) | The SRE Agent itself (preview API) |
| `azurerm_role_assignment` (SRE Agent Admin) | Grants the deploying principal admin access to the agent |

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.9
- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli) logged in to the target subscription
- Sufficient permissions to create resources and assign roles at subscription scope

## Steps

### 1. Authenticate to Azure

```bash
az login
az account set --subscription "<your-subscription-id>"
```

### 2. Configure variables

Copy the example file and fill in your values:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars`:

```hcl
environment_name = "srelab"        # used as part of all resource names
location         = "eastus2"       # swedencentral | eastus2 | australiaeast

subscription_id  = "00000000-0000-0000-0000-000000000000"
tenant_id        = "00000000-0000-0000-0000-000000000000"
```

> **Tip:** Run `az account show --query "{subscription:id, tenant:tenantId}"` to get both IDs.

### 3. Initialise Terraform

```bash
terraform init
```

### 4. Preview the changes

```bash
terraform plan
```

Review the plan and confirm the listed resources match expectations.

### 5. Apply

```bash
terraform apply
```

Type `yes` when prompted. Deployment takes approximately 2–3 minutes.

### 6. Retrieve outputs

After a successful apply, key values are printed automatically. To retrieve them later:

```bash
terraform output sre_agent_name
terraform output sre_agent_endpoint
terraform output agent_portal_url
```

The Application Insights connection string is marked sensitive; retrieve it with:

```bash
terraform output -raw app_insights_connection_string
```

## Clean up

To destroy all provisioned resources:

```bash
terraform destroy
```
