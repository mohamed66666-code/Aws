resource "aws_iam_role" "audit" {

  name               = "${var.project_name}-${var.environment}-audit-readonly"
  assume_role_policy = data.aws_iam_policy_document.audit_trust.json
  tags               = var.common_tags
}

resource "aws_iam_role_policy_attachment" "audit" {

  role       = aws_iam_role.audit.name
  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/SecurityAudit"
}

resource "aws_iam_policy" "permissions_boundary" {

  name        = "${var.project_name}-${var.environment}-developer-boundary"
  description = "Boundary example: explicitly limits developer permissions; customize before production."
  policy = jsonencode({
    Version = "2012-10-17", Statement = [{
      Sid = "DenyPrivilegeEscalation", Effect = "Deny", Action = ["iam:CreatePolicyVersion", "iam:SetDefaultPolicyVersion", "iam:AttachUserPolicy", "iam:AttachRolePolicy", "iam:PutUserPolicy", "iam:PutRolePolicy", "iam:CreateAccessKey"], Resource = "*"
      }
      , {
        Sid = "AllowReadOnlyAndScopedAppWork", Effect = "Allow", Action = ["ec2:Describe*", "s3:ListAllMyBuckets", "s3:GetBucketLocation", "logs:Describe*", "cloudwatch:Get*", "cloudwatch:List*"], Resource = "*"
      }
    ]
    }
  )
  tags = var.common_tags
}

resource "aws_iam_role" "developer_example" {
  name = "${var.project_name}-developer-example"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        AWS = "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"
      }
      Action = "sts:AssumeRole"
    }]
  })

  permissions_boundary = aws_iam_policy.permissions_boundary.arn

  tags = var.common_tags
}

resource "aws_iam_group" "read_only" {

  name = "${var.project_name}-${var.environment}-read-only"
}

resource "aws_iam_group_policy_attachment" "read_only" {
  group      = aws_iam_group.read_only.name
  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/ReadOnlyAccess"
}

resource "aws_iam_user" "lab" {

  count         = var.enable_iam_user_lab ? 1 : 0
  name          = "${var.project_name}-${var.environment}-lab-user"
  path          = "/lab/"
  force_destroy = false
  tags          = var.common_tags
}

resource "aws_iam_user_group_membership" "lab" {

  count  = var.enable_iam_user_lab ? 1 : 0
  user   = aws_iam_user.lab[0].name
  groups = [aws_iam_group.read_only.name]
}

resource "aws_iam_role" "cross_account_target" {
  count = var.trusted_account_id == null ? 0 : 1

  name = "${var.project_name}-${var.environment}-cross-account-readonly"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"

      Principal = {
        AWS = "arn:${data.aws_partition.current.partition}:iam::${var.trusted_account_id}:root"
      }

      Action = "sts:AssumeRole"

      Condition = {
        Bool = {
          "aws:MultiFactorAuthPresent" = "true"
        }
      }
    }]
  })

  tags = var.common_tags
}

resource "aws_iam_role_policy_attachment" "cross_account_readonly" {

  count      = var.trusted_account_id == null ? 0 : 1
  role       = aws_iam_role.cross_account_target[0].name
  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/ReadOnlyAccess"
}
