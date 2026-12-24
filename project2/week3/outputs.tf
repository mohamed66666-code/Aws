output "cloudfront_domain_name" {
  value = try(aws_cloudfront_distribution.this[0].domain_name, null)
}
output "origin_bucket_name" {
  value = aws_s3_bucket.origin.id
}
output "waf_arn" {
  value = try(aws_wafv2_web_acl.cloudfront[0].arn, null)
}
