resource "aws_cloudwatch_log_group" "vpc" {
  name              = "/${var.project_name}/${var.environment}/vpc-flow-logs"
  retention_in_days = var.log_retention_days
  tags              = var.common_tags
}
