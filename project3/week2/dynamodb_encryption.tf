resource "aws_dynamodb_table" "encrypted_lab" {
  count        = var.enable_dynamodb ? 1 : 0
  name         = "${var.project_name}-${var.environment}-encrypted-lab"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "RecordId"
  attribute {
    name = "RecordId"
    type = "S"
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = var.enable_kms ? aws_kms_key.data[0].arn : null
  }
  point_in_time_recovery {
    enabled = false
  }
  tags = var.common_tags
}
