output "central_logs_bucket_id" {
  value = aws_s3_bucket.central_logs.id
}

output "central_logs_bucket_arn" {
  value = aws_s3_bucket.central_logs.arn
}

output "integrated_project_vpc_flow_log_ids" {
  description = "Project 1 and Project 2 Flow Log IDs when integrated Flow Logs are enabled."
  value       = { for project, flow_log in aws_flow_log.integrated_project_vpcs : project => flow_log.id }
}

output "cloudtrail_kms_key_arn" {
  description = "KMS key ARN used to encrypt central CloudTrail logs and forensic evidence."
  value       = aws_kms_key.cloudtrail_key.arn
}

output "config_recorder_name" {
  value = aws_config_configuration_recorder_status.recorder_status.name
}
