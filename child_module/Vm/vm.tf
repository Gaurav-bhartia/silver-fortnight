resource "azurerm_network_interface" "nic" {
  name                = var.network_ic
  location            = var.rg_location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = var.ipconfiguration_name
    subnet_id                     = data.azurerm_subnet.front_subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = data.azurerm_public_ip.pip1.id
  }
}
data "azurerm_subnet" "front_subnet" {
  name                 = var.subnet_name
  virtual_network_name = var.vnet_name
  resource_group_name  = var.rg_name
}
data "azurerm_public_ip" "pip1" {
  name                = var.public_ip
  resource_group_name = var.rg_name
}
resource "azurerm_virtual_machine" "main" {
  name                  = var.virtualmachine_name
  location              = var.rg_location
  resource_group_name   = var.rg_name
  network_interface_ids = [azurerm_network_interface.nic.id]
  vm_size               = "Standard_B1s"
   storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "potato"
    admin_username = "Zarvis"
    }
  os_profile_linux_config {
    disable_password_authentication = false
  }
}