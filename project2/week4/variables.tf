variable "project_name" {
  type = string
}
variable "environment" {
  type = string
}
variable "vpc_id" {
  type = string
}
variable "enable_flow_logs" {
  type = bool
}
variable "enable_traffic_mirroring" {
  type = bool
}
variable "traffic_mirror_source_eni_id" {
  type = string
}
variable "traffic_mirror_target_id" {
  type = string
}
variable "log_retention_days" {
  type = number
}
variable "common_tags" {
  type = map(string)
}
