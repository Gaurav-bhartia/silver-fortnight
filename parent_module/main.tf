module "rg" {
  source      = "../child_module/rg"
  rg_name     = var.rg_name
  rg_location = var.rg_location
}
module "stg" {
  depends_on               = [module.rg]
  source                   = "../child_module/storage"
  storage_name             = var.storage_name
  rg_location              = var.rg_location
  rg_name                  = var.rg_name
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
}
module "vnet" {
  depends_on    = [module.rg]
  source        = "../child_module/vnet"
  vnet_name     = var.vnet_name
  rg_location   = var.rg_location
  rg_name       = var.rg_name
  address_space = var.address_space
}
module "subnet" {
  depends_on       = [module.vnet]
  source           = "../child_module/azurerm_subnet"
  subnet_name      = var.subnet_name
  rg_name          = var.rg_name
  vnet_name        = var.vnet_name
  address_prefixes = var.address_prefixes
}
module "pip" {
  source            = "../child_module/public_ip"
  depends_on        = [module.vnet]
  public_ip         = var.public_ip
  rg_name           = var.rg_name
  rg_location       = var.rg_location
  allocation_method = var.allocation_method
  sku               = var.sku
}
module "vm" {
  depends_on           = [module.subnet, module.pip]
  source               = "../child_module/Vm"
  network_ic           = var.network_ic
  rg_location          = var.rg_location
  ipconfiguration_name = var.ipconfiguration_name
  rg_name              = var.rg_name
  subnet_name          = var.subnet_name
  vnet_name            = var.vnet_name
  public_ip            = var.public_ip
  virtualmachine_name  = var.virtualmachine_name
}