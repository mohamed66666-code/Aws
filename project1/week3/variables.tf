variable "project_name" {

  type = string
}

variable "environment" {

  type = string
}

variable "vpc_cidr" {

  type = string
}

variable "availability_zones" {

  type = list(string)
}

variable "public_subnet_cidrs" {

  type = list(string)
}

variable "private_subnet_cidrs" {

  type = list(string)
}

variable "enable_nat_gateway" {

  type = bool
}

variable "enable_flow_logs" {

  type = bool
}

variable "enable_s3_endpoint" {

  type = bool
}

variable "enable_ssm_endpoints" {

  type = bool
}

variable "common_tags" {

  type = map(string)
}

variable "peer_vpc_cidrs" {
  description = "CIDRs of peered VPCs allowed through this VPC's NACLs and security group."
  type        = list(string)
  default     = []
}
