resource "azurerm_resource_group" "resource_group" {
  name     = "${var.resource_group_name}-1"
  location = var.resource_group_location
  tags     = var.common_tags
}

resource "azurerm_storage_account" "storage_account" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.resource_group_location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
  tags                     = var.common_tags
}