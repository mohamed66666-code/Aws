# Week 2 — IAM, Federation & Account Security

## File structure

- `iam.tf` — IAM roles, policies, groups and optional lab user.
- `access_analyzer.tf` — IAM Access Analyzer.
- `password_policy.tf` — IAM account password policy.
- `data.tf` — Account and partition data sources.

All `.tf` files in this week folder are loaded together by Terraform; splitting them is for organization and does not change module behavior.
