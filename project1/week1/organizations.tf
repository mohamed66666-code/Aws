resource "aws_organizations_organization" "this" {

  count       = var.enable_organizations ? 1 : 0
  feature_set = "ALL"
}

resource "aws_organizations_organizational_unit" "security" {

  count     = var.enable_organizations ? 1 : 0
  name      = "Security"
  parent_id = aws_organizations_organization.this[0].roots[0].id
}

resource "aws_organizations_organizational_unit" "workloads" {

  count     = var.enable_organizations ? 1 : 0
  name      = "Workloads"
  parent_id = aws_organizations_organization.this[0].roots[0].id
}

resource "aws_organizations_account" "members" {

  for_each = var.enable_organizations ? var.organization_accounts : {
  }

  name              = each.value.name
  email             = each.value.email
  role_name         = "OrganizationAccountAccessRole"
  close_on_deletion = false
  parent_id         = each.value.ou == "Security" ? aws_organizations_organizational_unit.security[0].id : aws_organizations_organizational_unit.workloads[0].id
  lifecycle {
    prevent_destroy = true
  }

}
