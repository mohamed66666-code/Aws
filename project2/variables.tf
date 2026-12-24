variable "common_tags" {
  type = map(string)

  default = {
    Project   = "Secure AWS Network Architecture and Hybrid Connectivity"
    ManagedBy = "Terraform"
  }
}

variable "project_name" {
  type    = string
  default = "secure-network-architecture"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.60.0.0/16"
}

variable "availability_zones" {
  type    = list(string)
  default = []
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.60.1.0/24", "10.60.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.60.11.0/24", "10.60.12.0/24"]
}

variable "enable_nat_gateway" {
  type    = bool
  default = false
}

variable "enable_bastion" {
  type    = bool
  default = false
}

variable "enable_ec2" {
  type    = bool
  default = false
}

variable "enable_alb" {
  type    = bool
  default = false
}

variable "enable_rds" {
  type    = bool
  default = false
}

variable "db_username" {
  type    = string
  default = "appadmin"
}

variable "db_password" {
  type      = string
  sensitive = true
  default   = null
}

variable "enable_vpc_peering" {
  type    = bool
  default = false
}

variable "peer_vpc_id" {
  type    = string
  default = null
}

variable "peer_vpc_cidr" {
  type    = string
  default = null
}

variable "enable_interface_endpoints" {
  type    = bool
  default = false
}

variable "enable_transit_gateway" {
  type    = bool
  default = false
}

variable "enable_site_to_site_vpn" {
  type    = bool
  default = false
}

variable "customer_gateway_ip" {
  type    = string
  default = null
}

variable "customer_gateway_bgp_asn" {
  type    = number
  default = 65000
}

variable "enable_client_vpn" {
  type    = bool
  default = false
}

variable "client_vpn_client_cidr" {
  type    = string
  default = "172.20.0.0/22"
}

variable "server_certificate_arn" {
  type    = string
  default = null
}

variable "enable_cloudfront" {
  type    = bool
  default = false
}

variable "enable_waf" {
  type    = bool
  default = false
}

variable "enable_shield_advanced" {
  type    = bool
  default = false
}

variable "enable_route53_record" {
  type    = bool
  default = false
}

variable "route53_zone_id" {
  type    = string
  default = null
}

variable "route53_record_name" {
  type    = string
  default = null
}

variable "enable_flow_logs" {
  type    = bool
  default = false
}

variable "enable_traffic_mirroring" {
  type    = bool
  default = false
}

variable "traffic_mirror_source_eni_id" {
  type    = string
  default = null
}

variable "traffic_mirror_target_id" {
  type    = string
  default = null
}

variable "log_retention_days" {
  type    = number
  default = 30
}

variable "on_premises_cidr" {
  type    = string
  default = null
}

variable "peer_route_table_ids" {
  description = "Project 1 route table IDs used for bidirectional VPC peering"
  type        = list(string)
  default     = []
}

variable "peer_vpc_cidrs" {
  description = "CIDRs of peered VPCs allowed through this VPC's NACLs and security group."
  type        = list(string)
  default     = []
}

variable "enable_s3_endpoint" {
  description = "Create an S3 gateway endpoint for the private subnets."
  type        = bool
  default     = false
}
