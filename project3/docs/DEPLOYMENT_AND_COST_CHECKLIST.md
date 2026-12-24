# Deployment & Cost Checklist

Before enabling an optional feature:
- Confirm region support and account eligibility.
- Confirm the service is not already managed by Project 1, 2 or 4.
- Check pricing, free-tier eligibility and ongoing storage/scan charges.
- Supply real subnet IDs, domain/hosted-zone IDs and secrets through secure inputs.
- Run `terraform fmt -recursive`, `terraform validate`, then inspect `terraform plan`.
- Apply only the reviewed plan and record evidence.
- Never use `terraform destroy` as a troubleshooting shortcut.

Cost/account-sensitive options disabled by default:
KMS customer-managed key, EBS volume, DynamoDB table, RDS instance, Glacier Vault,
ACM certificate workflow, Secrets Manager secret, SecureString parameter, WAF,
Macie and Macie classification job.

CloudHSM, VPN/IPSec and GuardDuty data-threat controls are documented/design
items or shared services rather than duplicate always-on deployments.
