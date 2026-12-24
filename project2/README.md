# Project 2 — Secure AWS Network Architecture & Hybrid Connectivity

This is a child Terraform module intended to be copied into the existing Project 4 root as `project2/`. It deliberately contains **no provider block and no backend block**; it inherits the root AWS provider and Terraform state.

## File layout

Each AWS service/resource family is kept in a separate `.tf` file under its corresponding week. Week 1 builds a separate VPC using `10.60.0.0/16` to avoid overlap with the existing Project 1 VPC (`10.40.0.0/16`) and Project 4 resources.

## Safe defaults

The VPC foundation is created by default. Potentially chargeable or account-dependent resources are present in code but disabled by default: NAT Gateway, bastion/EC2, ALB, RDS, peering, interface endpoints, Transit Gateway, Site-to-Site VPN, Client VPN, CloudFront, WAF, Shield Advanced, Route 53 record, Flow Logs, and Traffic Mirroring. Direct Connect, Shield concepts, and Global Accelerator comparison are documented rather than provisioned.

Set flags in the root `terraform.tfvars` only after reviewing costs, prerequisites, and the plan. RDS requires a non-null `db_password`. VPN options require their respective customer gateway/certificate inputs. Traffic Mirroring requires existing source ENI and mirror target IDs.

## Integration

Add the module block shown in `INTEGRATION_SNIPPET.md` to the **root Project 4 `main.tf`**. The module defaults are internal to Project 2; root variables must be passed as shown in the snippet. Do not copy or replace `provider.tf`, `backend.tf`, `.terraform.lock.hcl`, or the existing state.

## Validation

Run `terraform fmt -recursive`, `terraform init`, `terraform validate`, and then inspect `terraform plan`. This package was generated without access to your AWS account or Terraform CLI validation; do not apply until validation and plan review are clean.
