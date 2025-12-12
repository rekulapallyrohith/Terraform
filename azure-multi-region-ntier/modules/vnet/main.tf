resource "azurerm_virtual_network" "primary" {
  resource_group_name = var.resource_group_name
  location            = var.network_info.location
  name                = var.network_info.name
  address_space       = [var.network_info.address_space]

}

resource "azurerm_subnet" "subnets" {
  count                = length(var.public_subnets)
  name                 = var.public_subnets[count.index].name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.primary.name
  address_prefixes     = [var.public_subnets[count.index].address_prefixes]

  depends_on = [azurerm_virtual_network.primary]
}