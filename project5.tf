# Project 5 wiring. Copy this file next to main.tf, and the project5/ folder beside project1-3.
module "project5" {
  source = "./project5"

  # Project 2: containers run inside its VPC.
  vpc_id        = module.project2.vpc_id
  subnet_ids    = module.project2.public_subnet_ids
  allowed_cidrs = [module.project2.vpc_cidr, module.project1.vpc_cidr]

  # Project 3: the API exports data into the protected bucket (audited by Project 4 CloudTrail).
  data_bucket_arn  = module.project3.data_bucket_arn
  data_bucket_name = module.project3.data_bucket_name

  # Project 4: application security alarms generate an incident report.
  report_lambda_name = module.week3_enhancement.post_incident_report_lambda_name

  config_recorder_name = module.week1_logging.config_recorder_name

  github_repository = var.project5_github_repository
  alert_email       = var.project5_alert_email
  enable_containers = var.project5_enable_containers
  image_tag         = var.project5_image_tag

  enable_runtime_monitoring = var.project5_enable_runtime_monitoring
  create_guardduty_detector = !(var.enable_guardduty || var.enable_guardduty_auto_response)
}

variable "project5_github_repository" {
  description = "owner/repo allowed to push images through GitHub OIDC. Empty disables it."
  type        = string
  default     = ""
}

variable "project5_alert_email" {
  description = "Email for application security alerts. Empty disables the subscription."
  type        = string
  default     = ""
}

variable "project5_enable_containers" {
  description = "Run the Fargate service. Push an image to ECR first. Billable."
  type        = bool
  default     = false
}

output "project5_api_url" { value = module.project5.api_url }
output "project5_user_pool_id" { value = module.project5.user_pool_id }
output "project5_user_pool_client_id" { value = module.project5.user_pool_client_id }
output "project5_ecr_repository_url" { value = module.project5.ecr_repository_url }
output "project5_github_role_arn" { value = module.project5.github_role_arn }

variable "project5_image_tag" {
  description = "ECR image tag to run (the pipeline tags images with the commit SHA)."
  type        = string
  default     = "v1"
}

variable "project5_enable_runtime_monitoring" {
  description = "GuardDuty Runtime Monitoring for the Fargate service. Billable."
  type        = bool
  default     = false
}
