data "aws_vpc" "selected" {
  default = true
}

# 1. Quarantine / Isolation Security Group (Deny All Traffic)
resource "aws_security_group" "isolation_sg" {
  name        = "soar-quarantine-isolation-sg"
  description = "Zero-trust isolation security group for compromised instances"
  vpc_id      = data.aws_vpc.selected.id
  # No ingress and no egress rules = complete network isolation
}

# Separate quarantine SG in Project 2 VPC for the integrated IR target.
resource "aws_security_group" "project2_isolation_sg" {
  count       = var.enable_project2_quarantine_sg ? 1 : 0
  name        = "soar-quarantine-project2-isolation-sg"
  description = "Zero-trust isolation security group for Project 2 VPC"
  vpc_id      = var.project2_vpc_id
  # No ingress and no egress rules = complete network isolation
}

# 2. IAM Role for Remediation Lambda
resource "aws_iam_role" "soar_lambda_role" {
  name = "soar-ec2-isolation-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy" "soar_lambda_policy" {
  name = "soar-ec2-isolation-policy"
  role = aws_iam_role.soar_lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:ModifyInstanceAttribute",
          "ec2:DescribeInstances",
          "ec2:DescribeSecurityGroups",
          "ssm:SendCommand",
          "ssm:GetCommandInvocation"
        ]
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = ["events:PutEvents"]
        Resource = "arn:aws:events:${var.aws_region}:*:event-bus/default"
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "arn:aws:logs:*:*:*"
      }
    ]
  })
}

# Zip the Python script automatically
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda_remediation.py"
  output_path = "${path.module}/lambda_remediation.zip"
}

# 3. Remediation Lambda Function
resource "aws_lambda_function" "isolate_ec2" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "soar-isolate-compromised-ec2"
  role             = aws_iam_role.soar_lambda_role.arn
  handler          = "lambda_remediation.lambda_handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime          = "python3.11"
  timeout          = 90

  environment {
    variables = {
      ISOLATION_SG_ID = aws_security_group.isolation_sg.id
      ISOLATION_SG_MAP = jsonencode(merge(
        { (data.aws_vpc.selected.id) = aws_security_group.isolation_sg.id },
        var.enable_project2_quarantine_sg ? { (var.project2_vpc_id) = aws_security_group.project2_isolation_sg[0].id } : {}
      ))
      FORENSICS_BUCKET       = var.forensics_evidence_bucket
      PRE_ISOLATION_DOCUMENT = var.pre_isolation_document_name
      IR_TARGET_INSTANCE_IDS = jsonencode(var.ir_target_instance_ids)
    }
  }
}

# 4. Security Hub Custom Action (Disabled: requires Security Hub subscription)
# resource "aws_securityhub_action_target" "isolate_action" {
#   name        = "IsolateEC2Instance"
#   identifier  = "IsolateEC2Action"
#   description = "Triggers SOAR Lambda to isolate a compromised EC2 instance"
# }

# 5. EventBridge Rule listening to Security Hub Custom Action (Disabled with Security Hub)
# resource "aws_cloudwatch_event_rule" "securityhub_custom_action_rule" {
#   name        = "soar-securityhub-isolate-ec2-rule"
#   description = "Routes Security Hub IsolateEC2Action to Lambda"
#
#   event_pattern = jsonencode({
#     source      = ["aws.securityhub"]
#     detail-type = ["Security Hub Findings - Custom Action"]
#     resources   = [aws_securityhub_action_target.isolate_action.arn]
#   })
# }
#
# resource "aws_cloudwatch_event_target" "lambda_target" {
#   rule      = aws_cloudwatch_event_rule.securityhub_custom_action_rule.name
#   target_id = "IsolateEC2LambdaTarget"
#   arn       = aws_lambda_function.isolate_ec2.arn
# }
#
# resource "aws_lambda_permission" "allow_eventbridge" {
#   statement_id  = "AllowExecutionFromEventBridge"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.isolate_ec2.function_name
#   principal     = "events.amazonaws.com"
#   source_arn    = aws_cloudwatch_event_rule.securityhub_custom_action_rule.arn
# }