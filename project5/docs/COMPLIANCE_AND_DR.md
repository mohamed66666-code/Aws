# Compliance control matrix
Mapping for study purposes. It is not a certification or a legal compliance claim.

| Control | Implementation | GDPR | HIPAA | PCI-DSS |
|---|---|---|---|---|
| Access control | Cognito, RBAC and ABAC, least-privilege IAM | Art. 32 | 164.312(a) | Req. 7, 8 |
| Encryption at rest | DynamoDB, S3, ECR | Art. 32 | 164.312(a)(2)(iv) | Req. 3 |
| Encryption in transit | HTTPS only, HSTS | Art. 32 | 164.312(e) | Req. 4 |
| Logging and audit | CloudTrail, API and WAF logs | Art. 30 | 164.312(b) | Req. 10 |
| Vulnerability management | SAST, SCA, DAST, ECR scan | Art. 32 | 164.308(a)(1) | Req. 6, 11 |
| Backup and recovery | AWS Backup, PITR | Art. 32(1)(c) | 164.308(a)(7) | - |
| Incident response | Alarm, SNS, Project 4 report | Art. 33 | 164.308(a)(6) | Req. 12.10 |

# Backup and DR plan
- Targets: RPO 5 minutes (DynamoDB PITR), RTO 1 hour (restore plus terraform apply).
- Availability: Lambda, API Gateway and DynamoDB are multi-AZ by design; ECS runs 2 tasks in 2 AZs.
- Strategy: backup and restore, single region. Cross-region copy is future work.

## Resilience test (record results)
1. Create a note, then delete it.
2. Restore the table with PITR to a new table and confirm the note exists.
3. With containers enabled, stop one ECS task and confirm a replacement starts.

# Application incident response
1. Alarm `secure-app-waf-blocked-requests` sends an email and creates a report in the forensics bucket.
2. Check WAF logs (`aws-waf-logs-secure-app`) for source IP and rule.
3. Contain: add an IP block rule, or disable the Cognito user and revoke tokens.
4. Record timeline, root cause and lessons learned.
