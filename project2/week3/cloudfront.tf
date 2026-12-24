resource "aws_cloudfront_distribution" "this" {
  count               = var.enable_cloudfront ? 1 : 0
  enabled             = true
  comment             = "${var.project_name} private S3 origin distribution"
  default_root_object = "index.html"
  origin {
    domain_name              = aws_s3_bucket.origin.bucket_regional_domain_name
    origin_id                = "private-s3-origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.this.id
  }
  default_cache_behavior {
    target_origin_id       = "private-s3-origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true
    cache_policy_id        = "658327ea-f89d-4fab-a63d-7e88639e58f6"
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  web_acl_id = var.enable_waf ? aws_wafv2_web_acl.cloudfront[0].arn : null
  tags       = var.common_tags
}
