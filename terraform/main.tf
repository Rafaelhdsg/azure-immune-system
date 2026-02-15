# Azure Immune System (AIS) - Infrastructure as Code
# Purpose: Deploy security guardrails and baseline infrastructure.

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

# Example: Resource Group for AIS logs and automation
resource "azurerm_resource_group" "ais_mgmt" {
  name     = "rg-ais-management"
  location = "East US"
  
  tags = {
    Environment = "Management"
    Project     = "Azure Immune System"
    ManagedBy   = "Terraform"
  }
}

# Future: Add Azure Policy assignments and Automation Accounts here
