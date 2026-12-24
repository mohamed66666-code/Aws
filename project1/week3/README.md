# Week 3 — Secure Network Foundation

## File structure

- `internet_gateway.tf` — Internet Gateway.
- `subnets.tf` — Public and private subnets.
- `route_tables.tf` — Public/private route tables and associations.
- `nat_gateway.tf` — Optional NAT Gateway and Elastic IP.
- `security_groups.tf` — Security Groups.
- `network_acls.tf` — Network ACLs.
- `vpc_endpoints.tf` — S3 and optional SSM VPC endpoints.
- `flow_logs.tf` — VPC Flow Logs, log group and IAM role.
- `data.tf` — AWS region and availability zones.
- `locals.tf` — Availability Zone selection.

All `.tf` files in this week folder are loaded together by Terraform; splitting them is for organization and does not change module behavior.
