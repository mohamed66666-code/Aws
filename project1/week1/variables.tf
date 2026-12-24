variable "project_name" {

  type = string
}

variable "environment" {

  type = string
}

variable "enable_organizations" {

  type = bool
}

variable "organization_accounts" {

  type = map(object({

    email = string,

    name = string,

    ou = string
    }
  ))
}

variable "budget_limit" {

  type = number
}

variable "budget_email" {

  type    = string
  default = null
}

variable "common_tags" {

  type = map(string)
}
