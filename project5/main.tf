data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

module "week1" {
  source                      = "./week1"
  name                        = var.name
  github_repository           = var.github_repository
  create_github_oidc_provider = var.create_github_oidc_provider
  ecr_repository_arn          = module.week3.repository_arn
}

module "week2" {
  source           = "./week2"
  name             = var.name
  account_id       = data.aws_caller_identity.current.account_id
  region           = data.aws_region.current.region
  data_bucket_arn  = var.data_bucket_arn
  data_bucket_name = var.data_bucket_name
}

module "week3" {
  source            = "./week3"
  name              = var.name
  region            = data.aws_region.current.region
  vpc_id            = var.vpc_id
  subnet_ids        = var.subnet_ids
  allowed_cidrs     = var.allowed_cidrs
  enable_containers = var.enable_containers
  image_tag         = var.image_tag

  enable_runtime_monitoring = var.enable_runtime_monitoring
  create_guardduty_detector = var.create_guardduty_detector
}

module "week4" {
  source                  = "./week4"
  name                    = var.name
  account_id              = data.aws_caller_identity.current.account_id
  region                  = data.aws_region.current.region
  table_arn               = module.week2.table_arn
  api_name                = module.week2.api_name
  lambda_name             = module.week2.lambda_name
  web_acl_name            = module.week2.web_acl_name
  report_lambda_name      = var.report_lambda_name
  config_recorder_name    = var.config_recorder_name
  alert_email             = var.alert_email
  enable_conformance_pack = var.enable_conformance_pack
}
