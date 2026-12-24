module "week1" {
  source                 = "./week1"
  project_name           = var.project_name
  environment            = var.environment
  common_tags            = var.common_tags
  enable_access_point    = var.enable_access_point
  enable_access_analyzer = var.enable_access_analyzer
}

module "week2" {
  source               = "./week2"
  project_name         = var.project_name
  environment          = var.environment
  common_tags          = var.common_tags
  data_bucket_id       = module.week1.bucket_id
  data_bucket_arn      = module.week1.bucket_arn
  enable_kms           = var.enable_kms
  enable_kms_rotation  = var.enable_kms_rotation
  enable_encrypted_ebs = var.enable_encrypted_ebs
  enable_dynamodb      = var.enable_dynamodb
  enable_glacier_vault = var.enable_glacier_vault
  enable_encrypted_rds = var.enable_encrypted_rds
  db_subnet_ids        = var.db_subnet_ids
  db_password          = var.db_password

  db_vpc_id                   = var.db_vpc_id
  db_client_security_group_id = var.db_client_security_group_id
}

module "week3" {
  source                  = "./week3"
  project_name            = var.project_name
  environment             = var.environment
  common_tags             = var.common_tags
  enable_acm_certificate  = var.enable_acm_certificate
  domain_name             = var.domain_name
  route53_zone_id         = var.route53_zone_id
  enable_secret           = var.enable_secret
  secret_description      = var.secret_description
  enable_secure_parameter = var.enable_secure_parameter
  secure_parameter_value  = var.secure_parameter_value
  enable_api_waf          = var.enable_api_waf
}

module "week4" {
  source           = "./week4"
  project_name     = var.project_name
  environment      = var.environment
  common_tags      = var.common_tags
  data_bucket_id   = module.week1.bucket_id
  data_bucket_arn  = module.week1.bucket_arn
  enable_macie     = var.enable_macie
  enable_macie_job = var.enable_macie_job
}
