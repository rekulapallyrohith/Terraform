resource "azurerm_resource_group" "base" {
  name     = var.base_infra_info.resource_group_name
  location = var.base_infra_info.primary_region
}

module "primary_vnet" {
  source              = "./modules/vnet"
  resource_group_name = azurerm_resource_group.base.name
  network_info = {
    name          = "primary"
    location      = "centralindia"
    address_space = "10.101.0.0/16"
  }
  public_subnets = [{
    name             = "web"
    address_prefixes = "10.101.0.0/24"
    }, {
    name             = "app"
    address_prefixes = "10.101.1.0/24"
    }, {
    name             = "db"
    address_prefixes = "10.101.2.0/24"
  }]

}

module "secondary_vnet" {
  source              = "./modules/vnet"
  resource_group_name = azurerm_resource_group.base.name
  network_info = {
    name          = "secondary"
    location      = "southindia"
    address_space = "10.102.0.0/16"
  }
  public_subnets = [{
    name             = "web"
    address_prefixes = "10.102.0.0/24"
    }, {
    name             = "app"
    address_prefixes = "10.102.1.0/24"
    }, {
    name             = "db"
    address_prefixes = "10.102.2.0/24"
  }]

}

module "primary_web_nsg" {
  source              = "./modules/nsg"
  resource_group_name = azurerm_resource_group.base.name
  location            = var.primary_location
  name                = "web_nsg_primary"
  rules = [{
    name                       = "openssh"
    priority                   = 300
    direction                  = "Inbound"
    source_port_range          = "*"
    source_address_prefix      = "*"
    destination_port_range     = 22
    destination_address_prefix = "*"
    access                     = "Allow"
    }, {
    name                       = "openhttp"
    priority                   = 310
    direction                  = "Inbound"
    source_port_range          = "*"
    source_address_prefix      = "*"
    destination_port_range     = 80
    destination_address_prefix = "*"
    access                     = "Allow"

  }]
  depends_on = [azurerm_resource_group.base]

}

module "secondary_web_nsg" {
  source              = "./modules/nsg"
  resource_group_name = azurerm_resource_group.base.name
  location            = var.secondary_location
  name                = "web_nsg_secondary"
  rules = [{
    name                       = "openssh"
    priority                   = 300
    direction                  = "Inbound"
    source_port_range          = "*"
    source_address_prefix      = "*"
    destination_port_range     = 22
    destination_address_prefix = "*"
    access                     = "Allow"
    }, {
    name                       = "openhttp"
    priority                   = 310
    direction                  = "Inbound"
    source_port_range          = "*"
    source_address_prefix      = "*"
    destination_port_range     = 80
    destination_address_prefix = "*"
    access                     = "Allow"

  }]
  depends_on = [azurerm_resource_group.base]

}

module "primary_vm" {
    source = "./modules/linux-vm"
    public_ip_name = "primaryweb"
    nic_name = "primarywebnic"
    ssh_key_location = "~/.ssh/id_ed25519.pub"
    username = "Dell"
    vm_name = "pweb1"
    resource_group_name = azurerm_resource_group.base.name
    subnet_id = module.primary_vnet.subnet_ids[0]
    location = var.primary_location
    nsg_id = module.primary_web_nsg.id
  
}