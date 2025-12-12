# Public Ip

resource "azurerm_public_ip" "primary_web" {
  resource_group_name = var.resource_group_name
  location = var.location
  allocation_method = "Static"
  name = "primary_web"
}

# Network Interface

resource "azurerm_network_interface" "primary_web_nic" {
  name = "primary_web_nic"
  resource_group_name = var.resource_group_name
  location = var.location
  ip_configuration {
    name = "primary"
    subnet_id = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.primary_web.id
  }
  
}

resource "azurerm_linux_virtual_machine" "primary_web" {
  name = "web1"
  resource_group_name = var.resource_group_name
  location = var.location
  size = "Standard_B1s"
  admin_username = "Dell"
  network_interface_ids = [azurerm_network_interface.primary_web_nic.id]
  admin_ssh_key {
    username = "Dell"
    public_key = file("~/.ssh/id_rsa.pub")
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}

resource "azurerm_network_interface_security_group_association" "primary" {
  network_interface_id = azurerm_network_interface.primary_web_nic.id
  network_security_group_id = var.nsg_id
}