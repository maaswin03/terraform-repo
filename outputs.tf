output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_storage_account.storage_account.resource_group_name
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = azurerm_storage_account.storage_account.name
}

output "storage_account_endpoint" {
  description = "Name of the storage account"
  value       = azurerm_storage_account.storage_account.primary_blob_endpoint
}
