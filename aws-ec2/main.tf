resource "aws_instance" "web" {
  provider = aws.west
  ami                         = var.ami_id
  associate_public_ip_address = true
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = "demo-key"
  tags                        = var.tags
}