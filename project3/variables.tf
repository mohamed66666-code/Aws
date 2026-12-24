variable "project_name" {
  type    = string
  default = "aws-data-protection"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "common_tags" {
  type = map(string)
  default = {
    Project   = "AWS Data Protection Encryption Privacy Compliance"
    ManagedBy = "Terraform"
  }
}

variable "enable_access_point" {
  type    = bool
  default = false
}

variable "enable_access_analyzer" {
  type    = bool
  default = false
}

variable "enable_kms" {
  type    = bool
  default = false
}

variable "enable_kms_rotation" {
  type    = bool
  default = true
}

variable "enable_encrypted_ebs" {
  type    = bool
  default = false
}

variable "enable_dynamodb" {
  type    = bool
  default = false
}

variable "enable_glacier_vault" {
  type    = bool
  default = false
}

variable "enable_encrypted_rds" {
  type    = bool
  default = false
}

variable "db_subnet_ids" {
  type    = list(string)
  default = []
}

variable "db_password" {
  type      = string
  sensitive = true
  default   = null
}

variable "enable_acm_certificate" {
  type    = bool
  default = false
}

variable "domain_name" {
  type    = string
  default = null
}

variable "route53_zone_id" {
  type    = string
  default = null
}

variable "enable_secret" {
  type    = bool
  default = false
}

variable "secret_description" {
  type    = string
  default = "Application secret managed by Terraform"
}

variable "enable_secure_parameter" {
  type    = bool
  default = false
}

variable "secure_parameter_value" {
  type      = string
  sensitive = true
  default   = null
}

variable "enable_api_waf" {
  type    = bool
  default = false
}

variable "enable_macie" {
  type    = bool
  default = false
}

variable "enable_macie_job" {
  type    = bool
  default = false
}

variable "db_vpc_id" {
  description = "VPC that contains db_subnet_ids."
  type        = string
  default     = null
}

variable "db_client_security_group_id" {
  description = "Security group allowed to reach the database on 3306."
  type        = string
  default     = null
}
