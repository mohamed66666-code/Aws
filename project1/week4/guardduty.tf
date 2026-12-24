resource "aws_guardduty_detector" "this" {

  count  = var.enable_guardduty ? 1 : 0
  enable = true
}
