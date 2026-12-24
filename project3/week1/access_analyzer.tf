# Optional account/region-level analyzer. Keep disabled if Project 1 already manages one.
resource "aws_accessanalyzer_analyzer" "data_access" {
  count         = var.enable_access_analyzer ? 1 : 0
  analyzer_name = "${var.project_name}-${var.environment}-data-access"
  type          = "ACCOUNT"
  tags          = var.common_tags
}
