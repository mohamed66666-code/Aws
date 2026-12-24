resource "aws_sns_topic" "alerts" {
  name = "${var.name}-security-alerts"
}

resource "aws_sns_topic_subscription" "email" {
  count     = var.alert_email != "" ? 1 : 0
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

resource "aws_cloudwatch_metric_alarm" "waf_blocked" {
  alarm_name          = "${var.name}-waf-blocked-requests"
  namespace           = "AWS/WAFV2"
  metric_name         = "BlockedRequests"
  dimensions          = { WebACL = var.web_acl_name, Region = var.region, Rule = "ALL" }
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  threshold           = 5
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = [aws_sns_topic.alerts.arn]
}

# Application incident response: the alarm produces a report through Project 4.
resource "aws_cloudwatch_event_rule" "app_incident" {
  name = "${var.name}-app-incident"
  event_pattern = jsonencode({
    source        = ["aws.cloudwatch"]
    "detail-type" = ["CloudWatch Alarm State Change"]
    resources     = [aws_cloudwatch_metric_alarm.waf_blocked.arn]
    detail        = { state = { value = ["ALARM"] } }
  })
}

data "aws_lambda_function" "report" {
  function_name = var.report_lambda_name
}

resource "aws_cloudwatch_event_target" "report" {
  rule = aws_cloudwatch_event_rule.app_incident.name
  arn  = data.aws_lambda_function.report.arn

  input_transformer {
    input_paths    = { time = "$.time" }
    input_template = <<JSON
{"detail":{"incident_id":"APP-WAF","scenario":"Application attack blocked by WAF at <time>","severity":"Medium","affected_resources":["${var.api_name}"],"containment_actions":["AWS WAF blocked the requests"]}}
JSON
  }
}

resource "aws_lambda_permission" "report" {
  statement_id  = "AllowProject5AppIncident"
  action        = "lambda:InvokeFunction"
  function_name = var.report_lambda_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.app_incident.arn
}

resource "aws_cloudwatch_dashboard" "app" {
  dashboard_name = "${var.name}-dashboard"
  dashboard_body = jsonencode({
    widgets = [
      for i, w in [
        { title = "API requests and errors", metrics = [["AWS/ApiGateway", "Count", "ApiName", var.api_name], [".", "4XXError", ".", "."], [".", "5XXError", ".", "."]] },
        { title = "Lambda", metrics = [["AWS/Lambda", "Invocations", "FunctionName", var.lambda_name], [".", "Errors", ".", "."], [".", "Throttles", ".", "."]] },
        { title = "ECS CPU and memory", metrics = [["AWS/ECS", "CPUUtilization", "ClusterName", "${var.name}-cluster", "ServiceName", "${var.name}-service"], [".", "MemoryUtilization", ".", ".", ".", "."]] },
        { title = "WAF", metrics = [["AWS/WAFV2", "BlockedRequests", "WebACL", var.web_acl_name, "Region", var.region, "Rule", "ALL"], [".", "AllowedRequests", ".", ".", ".", ".", ".", "."]] }
        ] : {
        type       = "metric"
        x          = 0
        y          = i * 6
        width      = 24
        height     = 6
        properties = { title = w.title, metrics = w.metrics, region = var.region, stat = "Sum", period = 300 }
      }
    ]
  })
}
