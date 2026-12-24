# Child module: provider/backend are intentionally inherited from the calling root.
module "week1" {

  source                = "./week1"
  project_name          = var.project_name
  environment           = var.environment
  enable_organizations  = var.enable_organizations
  organization_accounts = var.organization_accounts
  budget_limit          = var.budget_limit
  budget_email          = var.budget_email
  common_tags           = var.common_tags
}

module "week2" {

  source                     = "./week2"
  project_name               = var.project_name
  environment                = var.environment
  enable_iam_identity_center = var.enable_iam_identity_center
  enable_iam_user_lab        = var.enable_iam_user_lab
  trusted_account_id         = var.trusted_account_id
  common_tags                = var.common_tags
}

module "week3" {

  source               = "./week3"
  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat_gateway   = var.enable_nat_gateway
  enable_flow_logs     = var.enable_flow_logs
  enable_s3_endpoint   = var.enable_s3_endpoint
  enable_ssm_endpoints = var.enable_ssm_endpoints
  peer_vpc_cidrs       = var.peer_vpc_cidrs
  common_tags          = var.common_tags
}

module "week4" {

  source                = "./week4"
  project_name          = var.project_name
  environment           = var.environment
  enable_config_rules   = var.enable_config_rules
  enable_security_hub   = var.enable_security_hub
  enable_guardduty      = var.enable_guardduty
  enable_org_cloudtrail = var.enable_org_cloudtrail
  enable_scp_guardrails = var.enable_scp_guardrails
  config_recorder_name  = var.config_recorder_name
  log_bucket_name       = var.log_bucket_name
  common_tags           = var.common_tags
}
