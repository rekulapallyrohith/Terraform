resource "azurerm_virtual_network" "base" {
  name                = var.virtual_network_info.name
  address_space       = var.virtual_network_info.address_space
  resource_group_name = azurerm_resource_group.base.name
  location            = azurerm_resource_group.base.location
  depends_on          = [azurerm_resource_group.base]
}

resource "azurerm_subnet" "subnets" {
  count                = length(var.subnets_info)
  name                 = var.subnets_info[count.index].name
  address_prefixes     = [var.subnets_info[count.index].address_prefix]
  resource_group_name  = azurerm_resource_group.base.name
  virtual_network_name = azurerm_virtual_network.base.name

}
resource "azurerm_network_security_group" "web" {
  name                = "web"
  resource_group_name = azurerm_resource_group.base.name
  location            = azurerm_resource_group.base.location
  security_rule {
    name                       = "openssh"
    description                = "ssh"
    protocol                   = local.protocol
    source_address_prefix      = local.anywhere
    source_port_range          = local.allports
    destination_address_prefix = local.anywhere
    destination_port_range     = local.ssh
    access                     = local.access
    direction                  = local.direction
    priority                   = 300
  }
  security_rule {
    name                       = "openhttp"
    description                = "http"
    protocol                   = local.protocol
    source_address_prefix      = local.anywhere
    source_port_range          = local.allports
    destination_address_prefix = local.anywhere
    destination_port_range     = local.http
    access                     = local.access
    direction                  = local.direction
    priority                   = 310
  }

}

resource "azurerm_network_security_group" "app" {
  name                = "app"
  resource_group_name = azurerm_resource_group.base.name
  location            = azurerm_resource_group.base.location
}

resource "azurerm_network_security_rule" "app_ssh" {
  resource_group_name         = azurerm_resource_group.base.name
  network_security_group_name = azurerm_network_security_group.app.name
  name                        = "openssh"
  description                 = "ssh"
  protocol                    = "Tcp"
  source_address_prefix       = "*"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "22"
  access                      = "Allow"
  direction                   = "Inbound"
  priority                    = 320
}

resource "azurerm_network_security_rule" "app_http" {
  resource_group_name         = azurerm_resource_group.base.name
  network_security_group_name = azurerm_network_security_group.app.name
  name                        = "openhttp"
  description                 = "http"
  protocol                    = "Tcp"
  source_address_prefix       = "*"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "80"
  access                      = "Allow"
  direction                   = "Inbound"
  priority                    = 350
}