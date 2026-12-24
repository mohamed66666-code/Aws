variable "project_name" {

  type = string
}

variable "environment" {

  type = string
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

variable "common_tags" {

  type = map(string)
}
