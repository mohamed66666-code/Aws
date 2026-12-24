# Data Protection Risk Register

| Risk | Impact | Preventive control | Detective evidence | Owner/action |
|---|---|---|---|---|
| Public S3 exposure | Data disclosure | Block Public Access, bucket policy | Access Analyzer/Macie review | Recheck policy and access |
| Unencrypted data | Confidentiality loss | SSE/KMS, encrypted storage | Configuration evidence | Remediate storage baseline |
| Exposed credentials | Unauthorized access | Secrets Manager/Parameter Store | CloudTrail and secret access logs | Rotate/revoke immediately |
| Weak TLS configuration | Interception risk | ACM/TLS policy | Certificate inventory and endpoint tests | Renew/update configuration |
| Excessive retention | Privacy/legal risk | Retention schedule/lifecycle | Periodic data inventory | Approve and enforce deletion |
| Missing audit trail | Delayed detection | Shared CloudTrail/CloudWatch | Log delivery checks | Restore logging and investigate |
