resource "aws_accessanalyzer_analyzer" "account" {
  analyzer_name = "${var.project_name}-${var.environment}-account-analyzer"
  type          = "ACCOUNT"

  tags = var.common_tags
}