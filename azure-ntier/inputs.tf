variable "resource_group_info" {
  type = object({
    name     = string
    location = string
  })
  #   default = {
  #     name     = "from-tf"
  #     location = "eastus"
  #   }

}

variable "virtual_network_info" {
  type = object({
    name          = string
    address_space = set(string)
  })
  #   default = {
  #     name          = "ntier-vnet"
  #     address_space = [ "10.0.0.0/16" ]
  #   }

}

variable "subnets_info" {
  type = list(object({
    name           = string
    address_prefix = string
  }))

}