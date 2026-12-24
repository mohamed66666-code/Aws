output "organization_id" {
  value = try(aws_organizations_organization.this[0].id, null)
}

output "budget_name" {
  value = aws_budgets_budget.monthly.name
}

output "member_account_ids" {
  value = {
    for k, v in aws_organizations_account.members :
    k => v.id
  }

}
