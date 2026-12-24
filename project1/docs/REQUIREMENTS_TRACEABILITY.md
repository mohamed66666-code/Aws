# PDF requirement traceability — Project 1

| PDF week/task or deliverable | Included implementation/evidence | Status on one personal account |
|---|---|---|
| W1 global infrastructure, Regions/AZs | WEEK1_FOUNDATIONS_AND_ROOT_CHECKLIST.md | Study/evidence |
| Shared responsibility, pricing, support, Well-Architected | same | Study/evidence |
| Organization, OUs, member accounts | week1/main.tf toggle | Requires Organizations management account |
| Consolidated billing | Organization + billing console checklist | Requires Organizations/payer setup |
| Budgets and cost guardrails | aws_budgets_budget | Deployable; alert only, not spending cap |
| MFA/root lockdown | manual root checklist | Human console action required |
| Account structure and OU/account diagram | ACCOUNT_STRUCTURE.md | Design; actual IDs after deployment |
| W2 IAM users/groups/roles/policies | week2/main.tf + IAM_POLICY_LIBRARY.md | Group/roles deploy; IAM user optional |
| Permission boundaries | week2/main.tf | Deployable example; tailor before prod |
| Identity vs resource policies | IAM_POLICY_LIBRARY.md | Documentation + examples |
| Access Analyzer | week2/main.tf | Deployable |
| Cross-account access + lab evidence | week2/main.tf + FEDERATION_AND_CROSS_ACCOUNT_LAB.md | Requires second account to fully test |
| Identity Center/SSO, ADFS/federation | FEDERATION_AND_CROSS_ACCOUNT_LAB.md | Architecture; tenant/IdP setup required |
| Access review report | ACCESS_REVIEW_TEMPLATE.md | Fill from IAM/Identity Center inventory |
| W3 VPC/CIDR/subnets/routes/IGW | week3/main.tf | Deployable |
| NAT | week3/main.tf toggle | Optional; hourly/data charges |
| Security groups/NACLs/segmentation | week3/main.tf + NETWORK_DESIGN.md | Baseline deployable; workload rules need tailoring |
| VPC endpoints | S3 gateway + optional SSM interface | Deployable; interface endpoints cost |
| VPC Flow Logs | week3/main.tf toggle | Optional; CloudWatch charges |
| VPC diagram, subnet/IP plan, SG/NACL matrix, checklist | NETWORK_DESIGN.md | Templates ready; update actual IDs |
| W4 org-wide CloudTrail | Reuse Project 4; optional gated resource | Needs Organization and central bucket |
| AWS Config | Reuse Project 4 recorder; managed rules toggle | Requires existing recorder/channel |
| Security Hub standards | week4/main.tf toggle | Optional; service charges may apply |
| GuardDuty | week4/main.tf toggle | Optional; usage charges may apply |
| Control Tower concepts | CONTROL_TOWER_AND_SCP.md | Design; not enabled in standalone account |
| SCP guardrails | week4/main.tf toggle + CONTROL_TOWER_AND_SCP.md | Requires Organizations management account |
| Tagging + IaC | common_tags + Terraform modules | Deployable; enforce via policy process |
| Landing zone IaC, compliance dashboard, final report | entire project + GOVERNANCE_COMPLIANCE.md + FINAL_REPORT_TEMPLATE.md | Populate with real plan/apply evidence |

**No claim of full operational completion is valid until the evidence columns are populated from a successful deployment.**
