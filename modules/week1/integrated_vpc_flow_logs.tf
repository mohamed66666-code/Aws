# Additive central Flow Logs for Project 1 and Project 2.
# The original default-VPC Flow Log is not changed.
resource "aws_flow_log" "integrated_project_vpcs" {
  for_each = var.integrated_vpc_ids

  log_destination      = "${aws_s3_bucket.central_logs.arn}/vpc-flow-logs"
  log_destination_type = "s3"
  traffic_type         = "ALL"
  vpc_id               = each.value

  tags = {
    Name        = "${var.project_name}-${each.key}-central-flow-logs"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

  depends_on = [aws_s3_bucket_policy.cloudtrail_bucket_policy]
}
