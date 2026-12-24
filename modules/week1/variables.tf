variable "aws_region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "integrated_vpc_ids" {
  description = "Named VPC IDs from other projects whose Flow Logs are delivered to this module's central S3 bucket."
  type        = map(string)
  default     = {}
}

variable "project3_data_bucket_arn" {
  description = "Project 3 S3 bucket ARN for the optional CloudTrail S3 data-event selector."
  type        = string
  default     = null
}

variable "enable_project3_s3_data_events" {
  description = "Enable S3 object-level events for the Project 3 data bucket in the central CloudTrail trail."
  type        = bool
  default     = false
}
