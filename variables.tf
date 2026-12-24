variable "aws_region" {
  description = "AWS region where project resources will be deployed"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the AWS threat detection project"
  type        = string
  default     = "aws-threat-detection"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be dev, test, or prod."
  }
}

variable "enable_integrated_vpc_flow_logs" {
  description = "Send Project 1 and Project 2 VPC Flow Logs to Project 4 central S3 logging. Delivery and storage may incur charges."
  type        = bool
  default     = true
}

variable "enable_project3_s3_data_events" {
  description = "Capture object-level CloudTrail data events for Project 3 S3 bucket. Data events incur additional charges."
  type        = bool
  default     = true
}

variable "enable_integrated_ir_target" {
  description = "Create an additional SSM-managed incident-response target inside Project 2 VPC. This creates a billable EC2 instance when enabled."
  type        = bool
  default     = true
}

variable "enable_guardduty_auto_response" {
  description = "Allow GuardDuty findings to trigger pre-isolation evidence collection and EC2 quarantine. This also enables GuardDuty and incurs its service charges. Enable only after reviewing the playbook."
  type        = bool
  default     = false
}

variable "enable_guardduty" {
  description = "Enable GuardDuty in Project 1. GuardDuty usage may incur charges."
  type        = bool
  default     = false
}

variable "enable_project3_encrypted_rds" {
  description = "Create Project 3's encrypted RDS inside Project 2 private subnets. Billable."
  type        = bool
  default     = false
}

variable "project3_db_password" {
  description = "Master password for Project 3 RDS. Supply through TF_VAR_project3_db_password."
  type        = string
  sensitive   = true
  default     = null
}
