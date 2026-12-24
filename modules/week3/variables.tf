variable "aws_region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}
variable "integrated_vpc_id" {
  description = "Project 2 VPC for the optional integrated incident-response target."
  type        = string
  default     = null
}

variable "integrated_subnet_id" {
  description = "Public subnet in Project 2 VPC for the optional SSM-managed incident-response target."
  type        = string
  default     = null
}

variable "enable_integrated_target" {
  description = "Create a separate IR test instance inside Project 2 VPC without replacing the existing default-VPC target."
  type        = bool
  default     = false
}
