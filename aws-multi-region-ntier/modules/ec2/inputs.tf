variable "ami_id" {
    type = string
}

variable "instance_type" {
    type = string
    default = "t3.micro"
  
}
variable "subnet_id" {
    type = string
    
}
variable "security_group_id" {
    type = string
    
  
}

variable "key_name" {
    type = string
  
}
variable "key_path" {
    type = string
    default = "~/.ssh/id_ed25519.pub"
  
}
variable "region" {
    type = string
  
}
# variable "user_data" {
#     type = string
#     nullable = true
  
# }
variable "build_id" {
    type = string
  
}