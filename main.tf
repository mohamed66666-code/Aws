locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "week1_logging" {
  source       = "./modules/week1"
  project_name = var.project_name
  aws_region   = var.aws_region
  environment  = var.environment

  # Add-on Flow Logs for the two existing VPCs; stable map keys keep planning deterministic.
  integrated_vpc_ids = var.enable_integrated_vpc_flow_logs ? {
    project1 = module.project1.vpc_id
    project2 = module.project2.vpc_id
  } : {}

  # Project 4's CloudTrail can optionally capture object-level activity in Project 3.
  project3_data_bucket_arn       = module.project3.data_bucket_arn
  enable_project3_s3_data_events = var.enable_project3_s3_data_events
}

#module "week2_threat_detection" {
#source       = "./modules/week2"
#aws_region   = var.aws_region
#project_name = var.project_name
#environment  = var.environment

#depends_on = [module.week1_logging]
#}

module "week3_incident_response" {
  source                   = "./modules/week3"
  project_name             = var.project_name
  aws_region               = var.aws_region
  environment              = var.environment
  integrated_vpc_id        = module.project2.vpc_id
  integrated_subnet_id     = module.project2.public_subnet_ids[0]
  enable_integrated_target = var.enable_integrated_ir_target

  #depends_on = [module.week2_threat_detection]
}
module "week3_enhancement" {
  source                = "./modules/week3/enhancement"
  ec2_ssm_role_name     = module.week3_incident_response.ec2_ssm_role_name
  forensics_kms_key_arn = module.week1_logging.cloudtrail_kms_key_arn
}
module "week4_automation" {
  source                         = "./modules/week4"
  project_name                   = var.project_name
  aws_region                     = var.aws_region
  environment                    = var.environment
  project2_vpc_id                = module.project2.vpc_id
  enable_project2_quarantine_sg  = true
  forensics_evidence_bucket      = module.week3_enhancement.forensics_evidence_bucket
  pre_isolation_document_name    = module.week3_enhancement.ssm_pre_isolation_document_name
  ir_target_instance_ids         = [module.week3_incident_response.target_instance_id, module.week3_incident_response.integrated_target_instance_id]
  enable_guardduty_auto_response = var.enable_guardduty_auto_response
}
module "project1" {
  source           = "./project1"
  enable_guardduty = var.enable_guardduty || var.enable_guardduty_auto_response

  # Peering routes are useless unless NACLs and security groups also allow the peer.
  peer_vpc_cidrs = [module.project2.vpc_cidr]
}
module "project2" {
  source = "./project2"

  # Establish bidirectional connectivity between the existing Project 1 and Project 2 VPCs.
  enable_vpc_peering   = true
  peer_vpc_cidrs       = [module.project1.vpc_cidr]
  enable_s3_endpoint   = true
  peer_vpc_id          = module.project1.vpc_id
  peer_vpc_cidr        = module.project1.vpc_cidr
  peer_route_table_ids = concat(module.project1.private_route_table_ids, [module.project1.public_route_table_id])
}

module "project3" {
  source = "./project3"

  # Any optional database deployment in Project 3 uses Project 2 private subnets.
  db_subnet_ids               = module.project2.private_subnet_ids
  db_vpc_id                   = module.project2.vpc_id
  db_client_security_group_id = module.project2.application_security_group_id
  enable_encrypted_rds        = var.enable_project3_encrypted_rds
  db_password                 = var.project3_db_password
}