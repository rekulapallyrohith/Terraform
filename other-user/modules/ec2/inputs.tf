variable "ami_id" {
    type = string
    default = "ami-0fc682b2a42e57ca2"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
  
}
variable "subnet_id" {
    type = string
    default = "subnet-0f599c6a71bcb30b3"
}
variable "security_group_id" {
    type = string
    default = "sg-0fe0fbe2e39ae1817"
  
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
    default = "1"
  
}