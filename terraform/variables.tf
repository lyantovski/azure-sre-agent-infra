variable "environment_name" {
  description = "Name of the environment (used for resource naming)."
  type        = string
  default     = "srelab"
}

variable "location" {
  description = "Primary Azure region for all resources."
  type        = string
  default     = "eastus2"

  validation {
    condition     = contains(["swedencentral", "eastus2", "australiaeast"], var.location)
    error_message = "location must be one of: swedencentral, eastus2, australiaeast."
  }
}

variable "subscription_id" {
  description = "Azure Subscription ID."
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID."
  type        = string
}
