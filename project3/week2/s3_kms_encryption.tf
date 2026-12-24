resource "aws_s3_bucket_server_side_encryption_configuration" "kms" {
  count  = var.enable_kms ? 1 : 0
  bucket = var.data_bucket_id
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.data[0].arn
      sse_algorithm     = "aws:kms"
    }
    bucket_key_enabled = true
  }
}
