variable "project_name" {

  type    = string
  default = "secure-landing-zone"

}

variable "environment" {

  type    = string
  default = "lab"

}

variable "common_tags" {

  type = map(string)
  default = {
    Project   = "Secure AWS Landing Zone"
    ManagedBy = "Terraform"

  }

}

variable "enable_organizations" {

  type    = bool
  default = false

}

variable "organization_accounts" {

  type = map(object({

    email = string,

    name = string,

    ou = string

    }

  ))
  default = {
  }

}

variable "budget_limit" {

  type    = number
  default = 10

}

variable "budget_email" {

  type    = string
  default = null

}

variable "enable_iam_identity_center" {

  type    = bool
  default = false

}

variable "enable_iam_user_lab" {

  type    = bool
  default = false

}

variable "trusted_account_id" {

  type    = string
  default = null

}

variable "vpc_cidr" {

  type    = string
  default = "10.40.0.0/16"

}

variable "availability_zones" {

  type    = list(string)
  default = []

}

variable "public_subnet_cidrs" {

  type    = list(string)
  default = ["10.40.1.0/24", "10.40.2.0/24"]

}

variable "private_subnet_cidrs" {

  type    = list(string)
  default = ["10.40.11.0/24", "10.40.12.0/24"]

}

variable "enable_nat_gateway" {

  type    = bool
  default = false

}

variable "enable_flow_logs" {

  type    = bool
  default = false

}

variable "enable_s3_endpoint" {

  type    = bool
  default = true

}

variable "enable_ssm_endpoints" {

  type    = bool
  default = false

}

variable "enable_config_rules" {

  type    = bool
  default = false

}

variable "enable_security_hub" {

  type    = bool
  default = false

}

variable "enable_guardduty" {

  type    = bool
  default = false

}

variable "enable_org_cloudtrail" {

  type    = bool
  default = false

}

variable "enable_scp_guardrails" {

  type    = bool
  default = false

}

variable "config_recorder_name" {

  type    = string
  default = "default"

}

variable "log_bucket_name" {

  type    = string
  default = null

}

variable "peer_vpc_cidrs" {
  description = "CIDRs of peered VPCs allowed through this VPC's NACLs and security group."
  type        = list(string)
  default     = []
}
