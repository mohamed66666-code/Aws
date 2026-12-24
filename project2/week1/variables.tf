variable "project_name" { type = string }
variable "environment" { type = string }
variable "vpc_cidr" { type = string }
variable "public_subnet_cidrs" { type = list(string) }
variable "private_subnet_cidrs" { type = list(string) }
variable "availability_zones" { type = list(string) }
variable "enable_nat_gateway" { type = bool }
variable "enable_bastion" { type = bool }
variable "enable_ec2" { type = bool }
variable "enable_alb" { type = bool }
variable "enable_rds" { type = bool }
variable "db_username" { type = string }
variable "db_password" {
  type      = string
  sensitive = true
}
variable "common_tags" { type = map(string) }

variable "peer_vpc_cidrs" {
  description = "CIDRs of peered VPCs allowed through this VPC's NACLs and security group."
  type        = list(string)
  default     = []
}

variable "enable_s3_endpoint" {
  type    = bool
  default = false
}
