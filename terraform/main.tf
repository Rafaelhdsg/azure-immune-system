terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "ais_mgmt" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_log_analytics_workspace" "ais_logs" {
  name                = var.log_analytics_workspace_name
  location            = azurerm_resource_group.ais_mgmt.location
  resource_group_name = azurerm_resource_group.ais_mgmt.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags                = var.tags
}

resource "azurerm_storage_account" "ais_logs_storage" {
  name                     = lower(substr("${replace(var.storage_account_name, "-", "")}${random_string.suffix.result}", 0, 24))
  resource_group_name      = azurerm_resource_group.ais_mgmt.name
  location                 = azurerm_resource_group.ais_mgmt.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
  tags                     = var.tags
}

resource "random_string" "suffix" {
  length  = 5
  special = false
  upper   = false
}

# Diagnostic Settings for the Resource Group itself
resource "azurerm_monitor_diagnostic_setting" "ais_rg_diagnostics" {
  name                       = "ais-rg-diagnostics"
  target_resource_id         = azurerm_resource_group.ais_mgmt.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.ais_logs.id
  storage_account_id         = azurerm_storage_account.ais_logs_storage.id

  enabled_log {
    category = "Audit"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}

# Example Policy Assignment: Enforce MFA for all users
# Note: This is a built-in policy. For custom policies, you'd define azurerm_policy_definition first.
resource "azurerm_policy_assignment" "ais_mfa_enforcement" {
  name                 = "ais-enforce-mfa-for-all-users"
  scope                = azurerm_resource_group.ais_mgmt.id                                                          # Assign to the management RG for example
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/c659d65f-ac2c-4af6-8a88-c49f68715754" # Example: Require MFA for all users
  display_name         = "AIS: Enforce MFA for all users in Management RG"
  description          = "This policy ensures that all users accessing resources within the AIS Management Resource Group have MFA enabled."

  parameters = <<JSON
{
  "effect": {
    "value": "AuditIfNotExists"
  }
}
JSON
}