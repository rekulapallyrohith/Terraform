terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.25.0"
    }
  }
}

resource "aws_vpc" "base" {
  cidr_block           = var.vpc_info.cidr
  enable_dns_hostnames = true
  tags                 = var.vpc_info.tags
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_subnet" "public" {
  count             = length(var.public_subnet)
  vpc_id            = aws_vpc.base.id
  cidr_block        = var.public_subnet[count.index].cidr_block
  tags              = var.public_subnet[count.index].tags
  availability_zone = var.public_subnet[count.index].az
  lifecycle {
    create_before_destroy = true
  }

  depends_on = [aws_vpc.base]

}

resource "aws_subnet" "private" {
  count             = length(var.private_subnet)
  vpc_id            = aws_vpc.base.id
  cidr_block        = var.private_subnet[count.index].cidr_block
  availability_zone = var.private_subnet[count.index].az
  tags              = var.private_subnet[count.index].tags
  lifecycle {
    create_before_destroy = true
  }

  depends_on = [aws_vpc.base]

}


resource "aws_internet_gateway" "base" {
  vpc_id = aws_vpc.base.id
  tags = {
    Name = "from-tf"
    Env  = "dev"
  }
  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_vpc.base]
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.base.id
  tags = {
    Name = "private"
    Env  = "dev"
  }
  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_subnet.private]

}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.base.id
  tags = {
    Name = "public"
    Env  = "dev"
  }
  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_subnet.public, aws_internet_gateway.base]

}

resource "aws_route" "internet" {
  route_table_id         = aws_route_table.public.id
  gateway_id             = aws_internet_gateway.base.id
  destination_cidr_block = local.anywhere
  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_internet_gateway.base, aws_route_table.public]

}

resource "aws_route_table_association" "public" {
  count          = length(var.public_subnet)
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public[count.index].id
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_route_table_association" "private" {
  count          = length(var.private_subnet)
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.private[count.index].id
  lifecycle {
    create_before_destroy = true
  }
}
resource "aws_security_group" "web" {
  name = var.web_security_group_info.name
  tags = var.web_security_group_info.tags
  vpc_id = aws_vpc.base.id
}

resource "aws_vpc_security_group_ingress_rule" "web" {
  count = length(var.web_security_group_info.ingress_rules)
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = var.web_security_group_info.ingress_rules[count.index].cidr_ipv4
  from_port         = var.web_security_group_info.ingress_rules[count.index].from_port
  to_port           = var.web_security_group_info.ingress_rules[count.index].to_port
  ip_protocol       = var.web_security_group_info.ingress_rules[count.index].ip_protocol
}

resource "aws_vpc_security_group_egress_rule" "web" {
  count = length(var.web_security_group_info.egress_rules)
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = var.web_security_group_info.egress_rules[count.index].cidr_ipv4
  ip_protocol       = var.web_security_group_info.egress_rules[count.index].ip_protocol
  from_port = var.web_security_group_info.egress_rules[count.index].from_port
  to_port = var.web_security_group_info.egress_rules[count.index].to_port
}