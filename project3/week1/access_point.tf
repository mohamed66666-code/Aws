resource "aws_s3_access_point" "data" {
  count  = var.enable_access_point ? 1 : 0
  name   = "dp-data-access"
  bucket = aws_s3_bucket.data.id
  public_access_block_configuration {
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
  }
}
