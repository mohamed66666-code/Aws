variable "name" {
  type    = string
  default = "secure-app"
}
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "allowed_cidrs" { type = list(string) }
variable "data_bucket_arn" { type = string }
variable "data_bucket_name" { type = string }
variable "report_lambda_name" { type = string }
variable "github_repository" {
  type    = string
  default = ""
}
variable "create_github_oidc_provider" {
  description = "Set false if the account already has the GitHub OIDC provider."
  type        = bool
  default     = true
}
variable "alert_email" {
  type    = string
  default = ""
}
variable "enable_containers" {
  type    = bool
  default = false
}
variable "enable_conformance_pack" {
  description = "Needs the AWS Config recorder created by Project 4."
  type        = bool
  default     = true
}
variable "image_tag" {
  type    = string
  default = "v1"
}
variable "enable_runtime_monitoring" {
  type    = bool
  default = false
}
variable "create_guardduty_detector" {
  description = "False when another project already owns the account's GuardDuty detector."
  type        = bool
  default     = true
}
variable "config_recorder_name" { type = string }
