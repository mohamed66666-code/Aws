resource "aws_shield_protection" "alb" {
  count        = var.enable_shield_advanced && var.alb_arn != null ? 1 : 0
  name         = "${var.project_name}-alb-shield-protection"
  resource_arn = var.alb_arn
}
