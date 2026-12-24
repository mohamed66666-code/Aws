resource "aws_s3_bucket" "athena_results" {
  bucket_prefix = "sna-athena-results-"
  force_destroy = false
  tags          = var.common_tags
}
resource "aws_s3_bucket_server_side_encryption_configuration" "athena_results" {
  bucket = aws_s3_bucket.athena_results.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
resource "aws_athena_workgroup" "network_analysis" {
  name = "${var.project_name}-network-analysis"
  configuration {
    enforce_workgroup_configuration = true
    result_configuration { output_location = "s3://${aws_s3_bucket.athena_results.bucket}/results/" }
  }
  tags = var.common_tags
}
