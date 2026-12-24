resource "aws_glacier_vault" "archive" {
  count = var.enable_glacier_vault ? 1 : 0
  name  = "${var.project_name}-${var.environment}-archive"
  tags  = var.common_tags
}
