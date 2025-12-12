variable "base_infra_info" {
  type = object({
    resource_group_name = optional(string, "multiregionntier")
    primary_region      = string
    secondary_region    = string
  })
}

variable "primary_network_info" {
  type = object({
    name          = string
    address_space = optional(string, "10.0.0.0/16")
    subnets = list(object({
      name             = string
      address_prefixes = string
    }))
  })

}
variable "resource_group_name" {
  type    = string
  default = "ntier"
}
variable "primary_location" {
  type    = string
  default = "centralindia"

}
variable "secondary_location" {
  type    = string
  default = "southindia"

}