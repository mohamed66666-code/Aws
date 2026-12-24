# Network architecture and subnet plan

- Dedicated Project 2 VPC: `10.60.0.0/16` (kept separate from Project 1 `10.40.0.0/16`).
- Public subnets: `10.60.1.0/24`, `10.60.2.0/24`.
- Private subnets: `10.60.11.0/24`, `10.60.12.0/24`.
- Public route table uses the Internet Gateway. Private route tables have no internet default route unless the optional NAT Gateway is enabled.
- Security groups are stateful; NACLs are stateless. The baseline public NACL is intentionally permissive for a lab and should be tightened for production.
- The database SG accepts MySQL only from the application SG.
