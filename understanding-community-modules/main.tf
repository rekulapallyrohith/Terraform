resource "azurerm_resource_group" "base" {
  name = "moduledemo"
  location = "centralindia"
}

module "my-vnet" {
  source  = "Azure/vnet/azurerm"
  version = "5.0.1"
  resource_group_name = azurerm_resource_group.base.name
  vnet_location = azurerm_resource_group.base.location
  address_space = [ "192.168.0.0/16" ]
  subnet_names = [ "web", "app", "db" ]
  subnet_prefixes = [ "192.168.0.0/24", "192.168.1.0/24", "192.168.2.0/24" ]
}