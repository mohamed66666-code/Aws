module "week1" {
  source               = "./week1"
  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway
  enable_bastion       = var.enable_bastion
  enable_ec2           = var.enable_ec2
  enable_alb           = var.enable_alb
  enable_rds           = var.enable_rds
  db_username          = var.db_username
  db_password          = var.db_password
  peer_vpc_cidrs       = var.peer_vpc_cidrs
  enable_s3_endpoint   = var.enable_s3_endpoint
  common_tags          = var.common_tags
}

module "week2" {
  source                     = "./week2"
  project_name               = var.project_name
  environment                = var.environment
  vpc_id                     = module.week1.vpc_id
  vpc_cidr                   = var.vpc_cidr
  on_premises_cidr           = var.on_premises_cidr
  private_subnet_ids         = module.week1.private_subnet_ids
  public_subnet_ids          = module.week1.public_subnet_ids
  private_route_table_ids    = module.week1.private_route_table_ids
  public_route_table_id      = module.week1.public_route_table_id
  enable_vpc_peering         = var.enable_vpc_peering
  peer_vpc_id                = var.peer_vpc_id
  peer_vpc_cidr              = var.peer_vpc_cidr
  peer_route_table_ids       = var.peer_route_table_ids
  enable_interface_endpoints = var.enable_interface_endpoints
  enable_transit_gateway     = var.enable_transit_gateway
  enable_site_to_site_vpn    = var.enable_site_to_site_vpn
  customer_gateway_ip        = var.customer_gateway_ip
  customer_gateway_bgp_asn   = var.customer_gateway_bgp_asn
  enable_client_vpn          = var.enable_client_vpn
  client_vpn_client_cidr     = var.client_vpn_client_cidr
  server_certificate_arn     = var.server_certificate_arn
  common_tags                = var.common_tags
}

module "week3" {
  source                 = "./week3"
  project_name           = var.project_name
  environment            = var.environment
  alb_arn                = module.week1.alb_arn
  enable_cloudfront      = var.enable_cloudfront
  enable_waf             = var.enable_waf
  enable_shield_advanced = var.enable_shield_advanced
  enable_route53_record  = var.enable_route53_record
  route53_zone_id        = var.route53_zone_id
  route53_record_name    = var.route53_record_name
  common_tags            = var.common_tags
}

module "week4" {
  source                       = "./week4"
  project_name                 = var.project_name
  environment                  = var.environment
  vpc_id                       = module.week1.vpc_id
  enable_flow_logs             = var.enable_flow_logs
  enable_traffic_mirroring     = var.enable_traffic_mirroring
  traffic_mirror_source_eni_id = var.traffic_mirror_source_eni_id
  traffic_mirror_target_id     = var.traffic_mirror_target_id
  log_retention_days           = var.log_retention_days
  common_tags                  = var.common_tags
}
