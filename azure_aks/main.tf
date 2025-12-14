resource "azurerm_resource_group" "base" {
  name = var.resource_group_name
  location = var.region
  tags = { 
    Environment = terraform.workspace
   }
}

resource "azurerm_kubernetes_cluster" "base" {
  name = var.cluster_name
  resource_group_name = azurerm_resource_group.base.name
  location = azurerm_resource_group.base.location
  dns_prefix = var.dns_prefix
  default_node_pool {
    name = var.default_node_pool_name
    vm_size = var.vm_size
    node_count = var.node_count
  }
  identity {
    type = var.identity
  }
  tags = { 
    Environment = terraform.workspace
   }

   depends_on = [ azurerm_resource_group.base ]
  
}

resource "null_resource" "cli" {
    triggers = {
        build_id = var.build_id
    }
    provisioner "local-exec" {
        command = "az aks get-credentials --resource-group rg-terraform --name my-aks-cluster --overwrite-existing"
      
    }
    depends_on = [ azurerm_kubernetes_cluster.base ]
  
}