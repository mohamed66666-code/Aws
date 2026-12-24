variable "project_name" { type = string }
variable "environment" { type = string }
variable "common_tags" { type = map(string) }
variable "enable_acm_certificate" { type = bool }
variable "domain_name" {
  type    = string
  default = null
}
variable "route53_zone_id" {
  type    = string
  default = null
}
variable "enable_secret" { type = bool }
variable "secret_description" { type = string }
variable "enable_secure_parameter" { type = bool }
variable "secure_parameter_value" {
  type      = string
  sensitive = true
  default   = null
}
variable "enable_api_waf" { type = bool }
