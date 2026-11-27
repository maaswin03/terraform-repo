# resource group name
variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"

  validation {
    condition     = length(var.resource_group_name) > 0
    error_message = "Please enter a valid resource group name"
  }
}

# resource group location
variable "resource_group_location" {
  type        = string
  description = "Name of the resource group location"

  validation {
    condition     = contains(["India South Central", "UAE North", "Malaysia West"], var.resource_group_location)
    error_message = "Please select a valid resource group location"
  }
}

# storage account name
variable "storage_account_name" {
  type        = string
  description = "Name of the storage account"

  validation {
    condition     = length(var.storage_account_name) > 3 && length(var.storage_account_name) <= 24
    error_message = "Please enter a valid storage account name"
  }
}

# account tier
variable "account_tier" {
  type        = string
  description = "Storage account tier"

  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "Please select a valid storage account tier"
  }
}

# account replication type
variable "account_replication_type" {
  type        = string
  description = "Storage account replication type"

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.account_replication_type)
    error_message = "Please select a valid storage account replication type"
  }
}

# common tags
variable "common_tags" {
  type        = map(string)
  description = "Common tags for the resource"

  validation {
    condition     = length(var.common_tags) > 0
    error_message = "Atleast one tag is required"
  }
}

