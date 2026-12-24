resource "aws_wafv2_web_acl" "api" {
  count       = var.enable_api_waf ? 1 : 0
  name        = "${var.project_name}-${var.environment}-api-protection"
  description = "Baseline API protection rules"
  scope       = "REGIONAL"

  default_action {
    allow {}
  }

  rule {
    name     = "AWSManagedCommonRuleSet"
    priority = 10
    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "common-rule-set"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "project3-api-waf"
    sampled_requests_enabled   = true
  }

  tags = var.common_tags
}
