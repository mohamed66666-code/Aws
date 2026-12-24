# Week 4 — Governance, Logging, Compliance & Automation

## File structure

- `config.tf` — AWS Config managed rules (reuses existing recorder).
- `securityhub.tf` — AWS Security Hub account baseline.
- `guardduty.tf` — Amazon GuardDuty detector.
- `scp.tf` — Optional Service Control Policy.
- `data.tf` — AWS account and partition data sources.

All `.tf` files in this week folder are loaded together by Terraform; splitting them is for organization and does not change module behavior.
