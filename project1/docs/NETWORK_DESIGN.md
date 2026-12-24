# Week 3 — VPC architecture, IP plan and network controls

```text
                         Internet
                            |
                           IGW
                            |
                 +----------+----------+
                 | Public route table  |
                 +----------+----------+
                    |               |
              Public subnet A  Public subnet B
                    |               |
              Private route tables (per AZ)
                    |               |
              Private subnet A Private subnet B
                    |               |
              Workloads / data (no public IP)
```

Default CIDR plan: VPC `10.40.0.0/16`; public `10.40.1.0/24`, `10.40.2.0/24`; private `10.40.11.0/24`, `10.40.12.0/24`. Confirm no overlap with existing Project 4 or on-premises networks before apply. NAT is optional and off by default. Without NAT or endpoints, private workloads cannot reach public AWS APIs/Internet. S3 Gateway endpoint is enabled by default; optional SSM Interface endpoints support private SSM traffic but have hourly/data processing costs.

## SG/NACL matrix (baseline)
| Control | Inbound | Outbound | Notes |
|---|---|---|---|
| Baseline SG | None | VPC CIDR only | Add per-workload SG rules; SG is stateful |
| Public NACL | VPC CIDR all protocols | VPC CIDR all protocols | Stateless; explicit internet rules/ephemeral ports required if internet workloads are added |
| Private NACL | VPC CIDR all protocols | VPC CIDR all protocols | Internal-only starter baseline; tighten by subnet/application |

## Checklist
- [ ] CIDR does not overlap any connected network.
- [ ] At least two AZs selected.
- [ ] No public IP on private workloads.
- [ ] SG ingress is source-restricted; no `0.0.0.0/0` admin ports.
- [ ] NACL rules include correct return/ephemeral traffic where required.
- [ ] Private egress path is intentional (NAT or endpoints).
- [ ] VPC Flow Logs enabled and retention/cost reviewed.
- [ ] Test route reachability and denied paths; save redacted evidence.
