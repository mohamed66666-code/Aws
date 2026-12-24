variable "project_name" { type = string }
variable "environment" { type = string }
variable "common_tags" { type = map(string) }
variable "data_bucket_id" { type = string }
variable "data_bucket_arn" { type = string }
variable "enable_kms" { type = bool }
variable "enable_kms_rotation" { type = bool }
variable "enable_encrypted_ebs" { type = bool }
variable "enable_dynamodb" { type = bool }
variable "enable_glacier_vault" { type = bool }
variable "enable_encrypted_rds" { type = bool }
variable "db_subnet_ids" { type = list(string) }
variable "db_password" {
  type      = string
  sensitive = true
  default   = null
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
