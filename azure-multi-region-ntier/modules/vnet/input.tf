variable "network_info" {
  type = object({
    name          = string
    address_space = optional(string, "10.0.0.0/16")
    location = optional(string, "centralus")
  })
  description = "the network information"
  default = {
    name = "ntier"
  }

}

variable "public_subnets" {
    type = list(object({
      name = string
      address_prefixes = string
    }))
    description = "public subnet information" 
}

variable "resource_group_name" {
    type = string
    description = "Resource group in which the network will be created"
  
}