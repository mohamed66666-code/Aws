# Custom EventBridge Rule to trigger isolation Lambda
# Can be triggered manually or from scripts via:
# aws events put-events --entries '[{"Source":"depi.ir.containment","DetailType":"IsolateEC2","Detail":"{\"instance_id\":\"i-xxxx\"}"}]'

resource "aws_cloudwatch_event_rule" "custom_isolate_ec2" {
  name        = "${var.project_name}-custom-isolate-ec2"
  description = "Triggers EC2 isolation Lambda from custom IR events"

  event_pattern = jsonencode({
    source      = ["depi.ir.containment"]
    detail-type = ["IsolateEC2"]
  })
}

resource "aws_cloudwatch_event_target" "isolate_lambda_target" {
  rule      = aws_cloudwatch_event_rule.custom_isolate_ec2.name
  target_id = "IsolateEC2Lambda"
  arn       = aws_lambda_function.isolate_ec2.arn
}

resource "aws_lambda_permission" "allow_eventbridge_isolate" {
  statement_id  = "AllowExecutionFromEventBridgeCustomIsolate"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.isolate_ec2.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.custom_isolate_ec2.arn
}

# Optional automatic response to GuardDuty findings. The Lambda collects evidence
# through SSM before applying the VPC-matched quarantine security group.
resource "aws_cloudwatch_event_rule" "guardduty_findings" {
  count       = var.enable_guardduty_auto_response ? 1 : 0
  name        = "${var.project_name}-guardduty-ir-findings"
  description = "Route GuardDuty findings to the incident response Lambda"
  event_pattern = jsonencode({
    source        = ["aws.guardduty"]
    "detail-type" = ["GuardDuty Finding"]
  })
}

resource "aws_cloudwatch_event_target" "guardduty_lambda_target" {
  count     = var.enable_guardduty_auto_response ? 1 : 0
  rule      = aws_cloudwatch_event_rule.guardduty_findings[0].name
  target_id = "GuardDutyIRLambda"
  arn       = aws_lambda_function.isolate_ec2.arn
}

resource "aws_lambda_permission" "allow_guardduty_eventbridge" {
  count         = var.enable_guardduty_auto_response ? 1 : 0
  statement_id  = "AllowExecutionFromGuardDutyEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.isolate_ec2.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.guardduty_findings[0].arn
}
