variable "project_name" { type = string }
variable "environment" { type = string }
variable "common_tags" { type = map(string) }
variable "data_bucket_id" { type = string }
variable "data_bucket_arn" { type = string }
variable "enable_macie" { type = bool }
variable "enable_macie_job" { type = bool }
