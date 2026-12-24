# Week 4 governance, logging and compliance

## Reuse existing Project 4 services
Project 4 already contains CloudTrail, AWS Config recorder/delivery channel and log storage. Reuse those resources. Project 1 adds Config managed rules only if explicitly enabled; do not create duplicate recorders, delivery channels, trails or buckets. Enable an organization trail only after confirming Organizations management account, central S3 bucket policy, KMS policy (if encrypted), and existing trail inventory.

## Security Hub baseline
When enabled, Security Hub enables the default standards supported by the provider/service in the Region. Review standards and controls, suppress only with documented justification, and route findings to the existing Project 4 detection workflow. Service charges may apply.

## GuardDuty
When enabled, deploys a detector in the current Region. Review finding types, severity, sample findings and response integration. Costs depend on monitored data sources/usage.

## Tagging strategy
Required tags: `Project`, `Environment`, `Owner`, `CostCenter`, `DataClassification`, `ManagedBy`. Use consistent values; avoid secrets or personal data in tags. Apply default tags through `common_tags` and enforce via code review/SCP/config rules where appropriate.

## Compliance dashboard template
| Control | Target | Source/evidence | Status | Owner | Remediation |
|---|---|---|---|---|---|
| Root MFA | Enabled | Account security evidence | Pending | | |
| No root access keys | Zero | Credential report | Pending | | |
| CloudTrail multi-region | Enabled | Project 4 trail | Pending | | |
| Config recorder | Recording | Project 4 Config | Pending | | |
| S3 public access | Blocked | Config/S3 account settings | Pending | | |
| EBS encryption | Enabled | Config rule | Pending | | |
| Security Hub standards | Enabled | Security Hub | Optional | | |
| GuardDuty | Enabled | Detector/findings | Optional | | |
| SCP baseline | Attached to OUs | Organizations | Requires Org | | |

Statuses must be based on live evidence: Pass / Fail / Not deployed / Not applicable. Never mark a control Pass based only on Terraform code or a design document.
