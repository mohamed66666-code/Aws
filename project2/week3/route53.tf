resource "aws_route53_record" "cloudfront" {
  count   = var.enable_route53_record && var.route53_zone_id != null && var.route53_record_name != null && var.enable_cloudfront ? 1 : 0
  zone_id = var.route53_zone_id
  name    = var.route53_record_name
  type    = "A"
  alias {
    name                   = aws_cloudfront_distribution.this[0].domain_name
    zone_id                = aws_cloudfront_distribution.this[0].hosted_zone_id
    evaluate_target_health = false
  }
}
