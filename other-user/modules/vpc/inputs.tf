variable "region" {
  type    = string
  default = "us-west-1"

}

variable "vpc_info" {
  type = object({
    cidr = optional(string, "172.16.0.0/16")
    tags = map(string)
  })
#   default = {
#     # cidr = "192.168.0.0/16"
#     tags = {
#       Name = "rohith-vpc"
#       Env  = "dev"
#     }
#   }


}

variable "public_subnet" {
  type = list(object({
    cidr_block = string
    az         = string
    tags       = map(string)
  }))
  description = "public subnet"
}

variable "private_subnet" {
  type = list(object({
    cidr_block = string
    az         = string
    tags       = map(string)
  }))
  description = "private subnets"
}

variable "web_security_group_info" {
  type = object({
    name = string
    tags = map(string)
    ingress_rules = list(object({
      cidr_ipv4   = string
      from_port   = number
      to_port     = number
      ip_protocol = string
    }))
    egress_rules = list(object({
      cidr_ipv4   = string
      ip_protocol = string
      from_port   = number
      to_port     = number
    }))
  })

}