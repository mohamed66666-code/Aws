resource "aws_cloudtrail" "organization" {

  count                         = var.enable_org_cloudtrail ? 1 : 0
  name                          = "${var.project_name}-${var.environment}-organization-trail"
  s3_bucket_name                = var.log_bucket_name
  is_multi_region_trail         = true
  is_organization_trail         = true
  enable_log_file_validation    = true
  include_global_service_events = true
}
