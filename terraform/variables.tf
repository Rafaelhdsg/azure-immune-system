variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Name of the resource group for AIS management resources"
  type        = string
  default     = "rg-ais-management"
}

variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace"
  type        = string
  default     = "loganalytics-ais"
}

variable "storage_account_name" {
  description = "Name of the Storage Account for logs"
  type        = string
  default     = "aislogsstorage"
}

variable "tags" {
  description = "A map of tags to assign to the resources"
  type        = map(string)
  default = {
    Environment = "Management"
    Project     = "Azure Immune System"
    ManagedBy   = "Terraform"
  }
}
