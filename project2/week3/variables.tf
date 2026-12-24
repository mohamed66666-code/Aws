variable "project_name" {
  type = string
}
variable "environment" {
  type = string
}
variable "alb_arn" {
  type = string
}
variable "enable_cloudfront" {
  type = bool
}
variable "enable_waf" {
  type = bool
}
variable "enable_shield_advanced" {
  type = bool
}
variable "enable_route53_record" {
  type = bool
}
variable "route53_zone_id" {
  type = string
}
variable "route53_record_name" {
  type = string
}
variable "common_tags" {
  type = map(string)
}
