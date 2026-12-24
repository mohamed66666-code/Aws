output "organization_id" {
  value = module.week1.organization_id
}

output "budget_name" {
  value = module.week1.budget_name
}

output "audit_role_arn" {
  value = module.week2.audit_role_arn
}

output "permission_boundary_arn" {
  value = module.week2.permission_boundary_arn
}

output "vpc_id" {
  value = module.week3.vpc_id
}

output "public_subnet_ids" {
  value = module.week3.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.week3.private_subnet_ids
}

output "config_rule_names" {
  value = module.week4.config_rule_names
}

output "vpc_cidr" {
  description = "Project 1 VPC CIDR used for network integration"
  value       = var.vpc_cidr
}

output "public_route_table_id" {
  value = module.week3.public_route_table_id
}

output "private_route_table_ids" {
  value = module.week3.private_route_table_ids
}
