variable "region" {
    type = string
    default = "eastus"
  
}

variable "resource_group_name" {
    type = string
    default = "rg-terraform"
  
}

variable "cluster_name" {
    type = string
    default = "my-aks-cluster"
  
}

variable "vm_size" {
    type = string
    default = "Standard_A2_v2"
  
}

variable "node_count" {
    type = number
    default = 3
  
}

variable "dns_prefix" {
    type = string
    default = "dns"
  
}

variable "identity" {
    type = string
    default = "SystemAssigned"
  
}

variable "default_node_pool_name" {
    type = string
    default = "agentpool"
  
}

variable "build_id" {
    type = string
    default = "2"
}