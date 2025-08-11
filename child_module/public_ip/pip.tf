resource "azurerm_public_ip" "pip" {
  name                = var.public_ip
  resource_group_name = var.rg_name
  location            = var.rg_location
  allocation_method   = var.allocation_method
  sku                 = var.sku
}
