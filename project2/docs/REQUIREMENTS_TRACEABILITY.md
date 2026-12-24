# Project 2 requirements traceability

| PDF requirement | Implementation | Default / limitation |
|---|---|---|
| VPC, public/private subnets, routes, IGW | week1/vpc.tf, subnets.tf, route_tables.tf, internet_gateway.tf | VPC baseline enabled |
| NAT Gateway | week1/nat_gateway.tf | Disabled; hourly/data charges |
| Bastion/SSM, EC2 | week1/ec2.tf | EC2/bastion disabled; SSM access is documented as a recommended access path, not an SSM Session Manager setup |
| ALB | week1/alb.tf | Disabled; hourly charges |
| RDS | week1/rds.tf | Disabled; requires db_password; charges apply |
| SG/NACL least privilege | week1/security_groups.tf, network_acls.tf | Baseline rules; review before production |
| VPC Peering | week2/peering.tf | Disabled; peer-side acceptance/routes needed |
| VPC endpoints / PrivateLink | week2/vpc_endpoints.tf | Disabled; interface endpoint hourly charges |
| Transit Gateway | week2/transit_gateway.tf | Disabled; hourly/data charges |
| Site-to-Site VPN | week2/site_to_site_vpn.tf | Disabled; real customer gateway required |
| Client VPN | week2/client_vpn.tf | Disabled; certificate/auth/routing required |
| Direct Connect concepts | docs/HYBRID_CONNECTIVITY.md | Design only; physical/provider service |
| CloudFront + S3 origin | week3/s3_origin.tf, cloudfront.tf | Private S3 origin always created; distribution disabled |
| WAF | week3/waf.tf | Disabled; CloudFront scope requires us-east-1 |
| Shield / Firewall Manager concepts | week3/shield.tf, docs/EDGE_SECURITY.md | Shield Advanced disabled/paid; Firewall Manager documented conceptually |
| Route 53 / health checks | week3/route53.tf, docs/EDGE_SECURITY.md | Record disabled; existing hosted zone required; health-check design documented |
| Global Accelerator comparison | docs/EDGE_SECURITY.md | Design only; paid service |
| Flow Logs / Traffic Mirroring / CloudWatch / Athena | week4/*.tf | Flow Logs and Traffic Mirroring disabled; Athena workgroup/log group resources included |
| Compromised instance isolation / evidence | docs/MONITORING_AND_IR.md | Runbook; lab execution evidence must be captured separately |
