data "aws_caller_identity" "current" {}

resource "aws_kms_key" "data" {
  count                   = var.enable_kms ? 1 : 0
  description             = "Project 3 data protection key"
  enable_key_rotation     = var.enable_kms_rotation
  deletion_window_in_days = 30
  policy                  = data.aws_iam_policy_document.kms_key_policy.json
  tags                    = var.common_tags
}

resource "aws_kms_alias" "data" {
  count         = var.enable_kms ? 1 : 0
  name          = "alias/${var.project_name}-${var.environment}-data"
  target_key_id = aws_kms_key.data[0].key_id
}

data "aws_iam_policy_document" "kms_key_policy" {
  statement {
    sid    = "EnableAccountAdministration"
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }
    actions   = ["kms:*"]
    resources = ["*"]
  }
}
