variable "primary_region" {
  type = string

}

variable "secondary_region" {
  type = string

}

# variable "web_security_group_info" {
#   type = object({
#     name = string
#     tags = map(string)
#     ingress_rules = list(object({
#       cidr_ipv4   = string
#       from_port   = number
#       to_port     = number
#       ip_protocol = string
#     }))
#     egress_rules = list(object({
#       cidr_ipv4   = string
#       ip_protocol = string
#     }))
#   })

# }

variable "primary_ami_id" {
  type = string
}

variable "secondary_ami_id" {
  type = string
}


variable "instance_type" {
  type = string

}
# variable "primary_subnet_id" {
#     type = string

# }

# variable "secondary_subnet_id" {
#     type = string
# }

# variable "primary_security_group_id" {
#     type = string

# }

# variable "secondary_security_group_id" {
#     type = string

# }

variable "primary_key_name" {
  type = string


}
variable "secondary_key_name" {
  type = string

}
variable "key_path" {
  type = string

}

# variable "build_id" {
#   type = string

# }

variable "primary_vpc_info" {
  type = object({
    cidr = string
    tags = map(string)
  })
}

variable "secondary_vpc_info" {
  type = object({
    cidr = string
    tags = map(string)
  })
}

variable "primary_security_group_info" {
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

variable "secondary_security_group_info" {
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

variable "primary_public_subnet" {
  type = list(object({
    cidr_block = string
    az         = string
    tags       = map(string)
  }))
  description = "public subnet"
}
variable "secondary_public_subnet" {
  type = list(object({
    cidr_block = string
    az         = string
    tags       = map(string)
  }))
  description = "public subnet"
}
variable "primary_private_subnet" {
  type = list(object({
    cidr_block = string
    az         = string
    tags       = map(string)
  }))
  description = "private subnets"
}
variable "secondary_private_subnet" {
  type = list(object({
    cidr_block = string
    az         = string
    tags       = map(string)
  }))
  description = "private subnets"
}