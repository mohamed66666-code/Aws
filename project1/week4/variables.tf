variable "project_name" {

  type = string
}

variable "environment" {

  type = string
}

variable "enable_config_rules" {

  type = bool
}

variable "enable_security_hub" {

  type = bool
}

variable "enable_guardduty" {

  type = bool
}

variable "enable_org_cloudtrail" {

  type = bool
}

variable "enable_scp_guardrails" {

  type = bool
}

variable "config_recorder_name" {

  type = string
}

variable "log_bucket_name" {

  type    = string
  default = null
}

variable "common_tags" {

  type = map(string)
}
