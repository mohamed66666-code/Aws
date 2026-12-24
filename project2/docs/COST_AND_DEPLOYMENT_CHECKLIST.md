# Cost and deployment checklist

- Review `terraform plan` and verify it only proposes resources you intend to create.
- NAT Gateway, ALB, RDS, EC2, interface endpoints, Transit Gateway, VPN, CloudFront, WAF, Shield Advanced, Flow Logs, Traffic Mirroring, and Athena/S3 storage can incur charges.
- Keep optional flags false unless the lab explicitly requires deployment and budget approval is available.
- Never set RDS password in source control. Supply it securely through an uncommitted tfvars file or environment/secret workflow.
- Verify the selected AZ count supports the subnet lists.
- The project uses a distinct VPC CIDR to avoid overlapping Project 1 network resources.
- Do not run `terraform destroy` against the shared Project 4 root.
