module "primary_vpc" {
  source = "./modules/vpc"
  providers = {
    aws = aws.primary
  }
  vpc_info = {
    cidr = var.primary_vpc_info.cidr
    tags = var.primary_vpc_info.tags
  }
  web_security_group_info = {
    name = var.primary_security_group_info.name
    tags = var.primary_security_group_info.tags
    ingress_rules = var.primary_security_group_info.ingress_rules
    egress_rules = var.primary_security_group_info.egress_rules
  }



  public_subnet = var.primary_public_subnet

  private_subnet = var.primary_private_subnet


}

module "secondary_vpc" {
  source = "./modules/vpc"
  providers = {
    aws = aws.secondary
  }
  vpc_info = {
    cidr = var.secondary_vpc_info.cidr
    tags = var.secondary_vpc_info.tags
  }
  web_security_group_info = {
    name = var.secondary_security_group_info.name
    tags = var.secondary_security_group_info.tags
    ingress_rules = var.secondary_security_group_info.ingress_rules
    egress_rules = var.secondary_security_group_info.egress_rules
  }



  public_subnet = var.secondary_public_subnet

  private_subnet = var.secondary_private_subnet


}

module "primary_instance" {
  source = "./modules/ec2"
  providers = {
    aws = aws.primary
  }
  ami_id            = var.primary_ami_id
  instance_type     = var.instance_type
  subnet_id         = module.primary_vpc.public_subnet_ids[0]
  security_group_id = module.primary_vpc.security_group_id
  key_name          = var.primary_key_name
  key_path          = var.key_path
  region            = var.primary_region
  # build_id          = var.build_id
}

module "secondary_instance" {
  source = "./modules/ec2"
  providers = {
    aws = aws.secondary
  }
  ami_id            = var.secondary_ami_id
  instance_type     = var.instance_type
  subnet_id         = module.secondary_vpc.public_subnet_ids[0]
  security_group_id = module.secondary_vpc.security_group_id
  key_name          = var.secondary_key_name
  key_path          = var.key_path
  region            = var.secondary_region
  # build_id          = var.build_id
}