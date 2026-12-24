output "aws_region" {
  description = "AWS region used by this project"
  value       = var.aws_region
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}
output "forensics_evidence_bucket" { value = module.week3_enhancement.forensics_evidence_bucket }
output "ssm_pre_isolation_document_name" { value = module.week3_enhancement.ssm_pre_isolation_document_name }
output "ssm_automation_role_arn" { value = module.week4_automation.ssm_automation_role_arn }
output "ssm_forensic_runbook_name" { value = module.week4_automation.ssm_forensic_runbook_name }
output "isolation_sg_id" {
  value = module.week4_automation.isolation_sg_id
}

output "target_instance_id" {
  value = module.week3_incident_response.target_instance_id
}

output "emergency_deny_all_policy_arn" {
  value = module.week3_incident_response.emergency_deny_all_policy_arn
}
output "project1_vpc_id" {
  value = module.project1.vpc_id
}

output "project2_vpc_id" {
  value = module.project2.vpc_id
}

output "project1_project2_vpc_peering_connection_id" {
  value = module.project2.vpc_peering_connection_id
}

output "project2_private_subnet_ids" {
  value = module.project2.private_subnet_ids
}


output "project3_data_bucket_arn" {
  description = "Project 3 data bucket included in central CloudTrail management-event coverage; object-level events are optional."
  value       = module.project3.data_bucket_arn
}

output "project4_central_logs_bucket_arn" {
  description = "Project 4 central audit and network logging bucket ARN."
  value       = module.week1_logging.central_logs_bucket_arn
}

output "integrated_project_vpc_flow_log_ids" {
  description = "Flow Log IDs for Project 1 and Project 2 (empty unless enable_integrated_vpc_flow_logs=true)."
  value       = module.week1_logging.integrated_project_vpc_flow_log_ids
}

output "integrated_ir_target_instance_id" {
  description = "Optional incident-response target in Project 2 VPC; null unless enabled."
  value       = module.week3_incident_response.integrated_target_instance_id
}
