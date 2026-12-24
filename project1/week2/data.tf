data "aws_caller_identity" "current" {
}

data "aws_iam_policy_document" "audit_trust" {
  statement {

    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {

      type        = "AWS"
      identifiers = ["arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"]
    }
    condition {

      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }

  }

}

data "aws_partition" "current" {
}
