# Project 1 — Secure AWS Landing Zone & Multi-Account Governance

This package follows the four weeks and deliverables listed in the supplied DEPI project PDF. It is a Terraform child module, not a replacement for your existing Project 4 root. It intentionally does **not** define a provider or backend and must inherit both from the existing root.

## Important deployment boundary
A single personal AWS account without AWS Organizations cannot deploy OUs, member accounts, consolidated billing, organization SCPs, organization CloudTrail, or Control Tower. Those requirements are included as implementation-ready Terraform toggles and design/evidence templates, but remain **not deployed** until using an Organizations management account with the required permissions. Never report design-only items as deployed.

Project 4 already provisions CloudTrail/Config/logging in your current architecture. Do not create a second trail or Config recorder. Keep `enable_org_cloudtrail=false` and `enable_config_rules=false` until you confirm the existing central trail, destination bucket policy, Config recorder and delivery channel. The module creates Config rules only; it does not create a recorder. CloudTrail organization trail is gated and requires an organization plus a suitable central log bucket.

## Structure
- `week1/`: Organizations/OUs/member accounts (optional), consolidated billing design, AWS Budgets, account security checklist.
- `week2/`: IAM roles/groups, least-privilege examples, permission boundary, Access Analyzer, password policy, cross-account role lab, federation/Identity Center design.
- `week3/`: VPC, public/private subnets, route tables, IGW, optional NAT, SG/NACL baseline, S3 Gateway endpoint, optional SSM Interface endpoints and VPC Flow Logs.
- `week4/`: Config managed rules, optional Security Hub/GuardDuty, optional organization trail and SCP example, tagging and compliance dashboard templates.
- `docs/`: architecture, matrices, checklists, federation, Control Tower, evidence and final report templates.

## Integration into existing Project 4 root
Copy the `project1` folder beside your current `main.tf`, then add:

```hcl
module "project1_landing_zone" {
  source = "./project1"
  # Set only the inputs you intend to deploy; defaults are conservative.
}
```

Do not add a second `terraform { backend ... }` or `provider "aws"` inside this child module. First back up state and run `terraform state list`; do not run `terraform destroy`.

## Safe first run
1. Configure AWS credentials for the intended account and confirm `aws sts get-caller-identity`.
2. Copy `terraform.tfvars.example` to your root's tfvars and edit email/CIDRs.
3. Start with all optional paid/organization features false. `enable_s3_endpoint=true` creates a Gateway endpoint; assess route-table coverage.
4. Run `terraform fmt -recursive`, `terraform init`, `terraform validate`, and `terraform plan` from the root. Review every planned resource before apply.
5. Save plan output and screenshots/evidence in `docs/evidence/`.

## Cost and safety
- NAT Gateway, Interface VPC endpoints, CloudWatch Flow Logs ingestion, GuardDuty and Security Hub can incur charges. Disabled by default.
- Budgets notify; they do not cap or stop spending.
- The sample developer permission boundary is intentionally restrictive and illustrative. Validate application-specific permissions before use.
- The IAM user lab is disabled by default. Prefer IAM Identity Center/federation and temporary role credentials over long-lived IAM users/access keys.
- Security groups have no ingress and only VPC-scoped egress by default. Add workload-specific rules deliberately.
- The NACLs are VPC-internal allow baselines. They are not a finished internet-facing application policy; customize and test ephemeral return traffic before attaching workloads.
- Terraform cannot enable root MFA or safely remove root credentials. Complete the human root-hardening checklist manually.

## Requirement traceability
See `docs/REQUIREMENTS_TRACEABILITY.md` for every PDF task and deliverable, its implementation path, evidence needed, and deployment limitation.


## Terraform file organization

Each week keeps one Terraform file per AWS service or closely related resource group, following the layout of Project 4. Terraform automatically loads all `.tf` files in a module directory; no manual include list is needed.
