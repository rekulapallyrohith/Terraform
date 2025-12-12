output "primary_instance_public_ip" {
  value = module.primary_instance.public_ip
}

output "secondary_instance_public_ip" {
  value = module.secondary_instance.public_ip
}

# output "primary_subnet_id" {
#     value = module.primary_vpc.public_subnet_ids[0]

# }

# output "secondary_subnet_id" {
#     value = module.secondary_vpc.public_subnet_ids[0]

# }

# output "primary_sg" {
#     value = module.primary_vpc.security_group_id

# }
# output "secondary_sg" {
#     value = module.secondary_vpc.security_group_id

# }

output "primary_web_url" {
  value = format("http://%s", module.primary_instance.public_ip)
}

output "secondary_web_url" {
  value = format("http://%s", module.secondary_instance.public_ip)

}