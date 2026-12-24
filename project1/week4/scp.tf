resource "aws_organizations_policy" "deny_leave_org" {

  count       = var.enable_scp_guardrails ? 1 : 0
  name        = "DenyLeaveOrganization"
  description = "Prevent member accounts from leaving organization."
  type        = "SERVICE_CONTROL_POLICY"
  content = jsonencode({
    Version = "2012-10-17", Statement = [{
      Sid = "DenyLeaveOrganization", Effect = "Deny", Action = ["organizations:LeaveOrganization"], Resource = "*"
      }
    ]
    }
  )
}

resource "aws_organizations_policy_attachment" "deny_leave_root" {

  count     = var.enable_scp_guardrails ? 1 : 0
  policy_id = aws_organizations_policy.deny_leave_org[0].id
  target_id = data.aws_caller_identity.current.account_id
}
