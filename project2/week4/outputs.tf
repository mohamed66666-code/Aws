output "flow_log_id" {
  value = try(aws_flow_log.vpc[0].id, null)
}
output "cloudwatch_log_group_name" {
  value = aws_cloudwatch_log_group.vpc.name
}
output "athena_workgroup" {
  value = aws_athena_workgroup.network_analysis.name
}
