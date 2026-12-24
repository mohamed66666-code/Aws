# Project 3 - AWS Data Protection, Encryption & Privacy Compliance

This is a child Terraform module designed to be added to the existing AWS project root.
It intentionally does not declare its own AWS provider or backend. It inherits the root
provider, region, credentials, state and default tags.

## Folder layout

- `week1/`: Data lifecycle and S3 security baseline.
- `week2/`: KMS and encryption-at-rest integrations.
- `week3/`: ACM/TLS, Secrets Manager, Parameter Store and API WAF.
- `week4/`: Macie and privacy/compliance readiness.
- `docs/`: Data classification, key hierarchy, DLP and compliance evidence.

Every AWS service/resource family is kept in its own `.tf` file.

## Safe defaults

Only the private S3 data bucket baseline is created by default. Cost-sensitive,
account-specific, or dependency-heavy resources are disabled by default:
KMS key, EBS volume, DynamoDB table, RDS, Glacier vault, ACM certificate,
Secrets Manager secret, SecureString parameter, WAF, Macie and Macie job.

Do not enable optional resources until their required IDs, subnet groups, domain,
DNS zone, permissions and costs have been reviewed.

## Integration

From the existing repository root, add:

```hcl
module "project3" {
  source = "./project3"
}
```

Then run:

```powershell
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

Review the complete plan before `terraform apply`. Never use `terraform destroy`
to troubleshoot this module.

## Important shared-account notes

- Project 4 already contains GuardDuty-related code. This module does not create a
  second GuardDuty detector; GuardDuty data-threat monitoring is documented as a
  shared service to avoid duplicate account-level detectors.
- Project 1/4 may already manage CloudTrail, Config, and Access Analyzer. Access
  Analyzer in this module is optional and should remain disabled if an analyzer
  already exists in the same account/region.
- CloudHSM is included as a design/concept deliverable only. A real CloudHSM cluster
  is expensive and is not created by default.
- AWS Backup, multi-region replication and production compliance certification
  require separate operational design and validation; this project provides
  implementation templates and evidence checklists, not a compliance certification.
