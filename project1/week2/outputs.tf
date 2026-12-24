output "audit_role_arn" {
  value = aws_iam_role.audit.arn
}

output "permission_boundary_arn" {
  value = aws_iam_policy.permissions_boundary.arn
}

output "access_analyzer_arn" {
  value = aws_accessanalyzer_analyzer.account.arn
}

output "cross_account_role_arn" {
  value = try(aws_iam_role.cross_account_target[0].arn, null)
}
