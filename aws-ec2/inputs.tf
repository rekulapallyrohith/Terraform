variable "ami_id" {
  type    = string
  default = "ami-0ebf411a80b6b22cb"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"

}
variable "subnet_id" {
  type    = string
  default = "subnet-0f599c6a71bcb30b3"
}
variable "security_group_id" {
  type    = string
  default = "sg-0bf4b46ac70fd8ffc"

}
variable "tags" {
  type = map(string)
  default = {
    Name = "web-instance"
  }
}