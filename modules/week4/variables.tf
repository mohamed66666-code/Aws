variable "aws_region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}
variable "project2_vpc_id" {
  description = "Project 2 VPC ID for the integrated quarantine security group."
  type        = string
  default     = null
}

variable "forensics_evidence_bucket" {
  description = "Forensic evidence bucket used by the pre-isolation SSM collection document."
  type        = string
  default     = ""
}

variable "pre_isolation_document_name" {
  description = "SSM document invoked before quarantine to collect volatile evidence."
  type        = string
  default     = ""
}

variable "enable_guardduty_auto_response" {
  description = "Create a GuardDuty EventBridge trigger for the IR Lambda. Disabled by default."
  type        = bool
  default     = false
}

variable "enable_project2_quarantine_sg" {
  description = "Create the quarantine security group in Project 2 VPC using a plan-time boolean."
  type        = bool
  default     = false
}

variable "ir_target_instance_ids" {
  description = "Explicit allowlist of IR lab instances that the remediation Lambda may quarantine."
  type        = list(string)
  default     = []
}
