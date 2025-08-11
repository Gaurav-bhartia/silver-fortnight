resource "azurerm_storage_account" "stg" {
  name = var.storage_name
  location = var.rg_location
  resource_group_name = var.rg_name
  account_tier              = var.account_tier
  account_replication_type = var.account_replication_type
}
