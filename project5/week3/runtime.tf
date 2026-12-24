# Runtime security: GuardDuty Runtime Monitoring agent for Fargate tasks. Billable.
variable "enable_runtime_monitoring" { type = bool }
variable "create_guardduty_detector" { type = bool }

resource "aws_guardduty_detector" "this" {
  count  = var.enable_runtime_monitoring && var.create_guardduty_detector ? 1 : 0
  enable = true
}

data "aws_guardduty_detector" "existing" {
  count = var.enable_runtime_monitoring && !var.create_guardduty_detector ? 1 : 0
}

resource "aws_guardduty_detector_feature" "runtime" {
  count       = var.enable_runtime_monitoring ? 1 : 0
  detector_id = var.create_guardduty_detector ? aws_guardduty_detector.this[0].id : data.aws_guardduty_detector.existing[0].id
  name        = "RUNTIME_MONITORING"
  status      = "ENABLED"

  additional_configuration {
    name   = "ECS_FARGATE_AGENT_MANAGEMENT"
    status = "ENABLED"
  }
}
