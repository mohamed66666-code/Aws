# Control Tower concepts and SCP guardrails

AWS Control Tower provides a governed multi-account landing zone built on Organizations, accounts, OUs, account factory, controls/guardrails and centralized logging. It requires a suitable management account and supported prerequisites; it is not provisioned by this standalone module. In a personal account without Organizations, present this as architecture and do not claim deployment.

## SCP guardrail examples (review before use)
- Deny leaving the Organization for member accounts.
- Deny disabling required security logging or tampering with the central log archive.
- Restrict deployment to approved Regions while exempting required global services.
- Deny public S3 access settings from being weakened.
- Require approved encryption and protect security tooling roles.

SCPs do not grant permissions and do not apply to the management account. Test policies in a sandbox OU, account for service-linked roles and break-glass access, and avoid broad Deny statements that can lock out operations. Terraform includes only a small optional `DenyLeaveOrganization` example and only when enabled; expand after policy simulation and review.
