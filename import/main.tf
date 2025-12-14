resource "aws_vpc" "web" {
  cidr_block = "10.0.0.0/16"
  region     = "eu-west-1"
  tags = {
    "Name" = "project-vpc"
  }
  

}

resource "aws_subnet" "web" {
    availability_zone                              = "eu-west-1a"
    cidr_block                                     = "10.0.0.0/20"
    region                                         = "eu-west-1"
    tags                                           = {
        "Name" = "project-subnet-public1-eu-west-1a"
    }
    vpc_id                                         = aws_vpc.web.id
}


# resource "aws_subnet" "public" {
#     count = length(var.public_subnets)
#     availability_zone = var.public_subnets.az
#     vpc_id = aws_vpc.web.id
#     cidr_block = var.public_subnets.cidr_block
# }


resource "aws_route_table" "web" {
    region           = "eu-west-1"
    route            = [
        {
            carrier_gateway_id         = null
            cidr_block                 = "0.0.0.0/0"
            core_network_arn           = null
            destination_prefix_list_id = null
            egress_only_gateway_id     = null
            gateway_id                 = "igw-0aec4885deb3a34ef"
            ipv6_cidr_block            = null
            local_gateway_id           = null
            nat_gateway_id             = null
            network_interface_id       = null
            transit_gateway_id         = null
            vpc_endpoint_id            = null
            vpc_peering_connection_id  = null
        },
    ]
    tags             = {
        "Name" = "project-rtb-public"
    }
   
    vpc_id           = aws_vpc.web.id
}