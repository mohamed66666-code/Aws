resource "aws_macie2_account" "this" {
  count  = var.enable_macie ? 1 : 0
  status = "ENABLED"
}

resource "aws_macie2_classification_job" "data_bucket" {
  count       = var.enable_macie_job ? 1 : 0
  job_type    = "ONE_TIME"
  name        = "${var.project_name}-${var.environment}-data-review"
  description = "One-time sensitive data discovery for the Project 3 data bucket"

  s3_job_definition {
    bucket_definitions {
      account_id = data.aws_caller_identity.current.account_id
      buckets    = [var.data_bucket_id]
    }
  }

  depends_on = [aws_macie2_account.this]

  lifecycle {
    precondition {
      condition     = var.enable_macie
      error_message = "Enable Macie before enabling a Macie classification job."
    }
  }
}

data "aws_caller_identity" "current" {}
