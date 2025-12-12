locals {
  anywhere  = "0.0.0.0/0"
  http      = 80
  ssh       = 22
  protocol  = "Tcp"
  access    = "Allow"
  direction = "Inbound"
  allports = "*"
}