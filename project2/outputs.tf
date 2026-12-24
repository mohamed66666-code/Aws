output "vpc_id" {
  value = module.week1.vpc_id
}
output "public_subnet_ids" {
  value = module.week1.public_subnet_ids
}
output "private_subnet_ids" {
  value = module.week1.private_subnet_ids
}
output "alb_dns_name" {
  value = module.week1.alb_dns_name
}
output "cloudfront_domain_name" {
  value = module.week3.cloudfront_domain_name
}
output "flow_log_id" {
  value = module.week4.flow_log_id
}

output "vpc_peering_connection_id" {
  description = "Peering connection between Project 1 and Project 2 VPCs"
  value       = module.week2.vpc_peering_connection_id
}

output "vpc_cidr" {
  value = var.vpc_cidr
}

output "application_security_group_id" {
  value = module.week1.application_security_group_id
}

output "ec2_role_name" {
  value = module.week1.ec2_role_name
}
