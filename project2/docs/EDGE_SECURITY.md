# Edge security notes

The S3 origin is private, encrypted, versioned, and blocks public access. CloudFront and its Origin Access Control are configured in separate files. CloudFront/WAF CloudFront scope requires the AWS provider region to be `us-east-1` (the existing Project 4 root provider currently uses that region). WAF managed common rules are optional. Shield Advanced is a paid subscription/service and is disabled. Route 53 alias record requires an existing hosted zone and a domain name. Global Accelerator is a comparison/design deliverable only.

AWS Firewall Manager is included as a governance/design topic only; it requires AWS Organizations and an administrator account. Global Accelerator is a comparison/design topic and is not provisioned. Route 53 health checks are described as a design deliverable; no health check is created until a monitored endpoint and failover policy are chosen.
