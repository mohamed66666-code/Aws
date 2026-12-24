# Project 3 Requirements Traceability

| PDF requirement | Terraform/document location | Default |
|---|---|---|
| Data lifecycle and classification | `docs/DATA_CLASSIFICATION.md` | Documentation |
| S3 bucket policy, versioning, encryption, public access block | `week1/main.tf`, `week1/bucket_policy.tf` | S3 baseline enabled |
| S3 access points | `week1/access_point.tf` | Disabled |
| Access Analyzer | `week1/access_analyzer.tf` | Disabled; check Project 1 |
| KMS key policy and rotation | `week2/main.tf`, `docs/KMS_KEY_HIERARCHY.md` | Disabled |
| KMS grants | `week2/kms_grants.tf` | Design template |
| Encrypt S3, RDS, DynamoDB, EBS, Glacier | `week2/*_encryption.tf`, `week2/rds_encryption.tf`, `week2/glacier_vault.tf` | Disabled |
| CloudHSM concepts | `docs/KMS_KEY_HIERARCHY.md` | Documentation |
| TLS/ACM and certificate inventory | `week3/acm_certificate.tf`, `docs/ENCRYPTION_IN_TRANSIT.md` | Disabled |
| Secrets Manager and Parameter Store | `week3/main.tf`, `week3/secrets_manager.tf`, `week3/parameter_store.tf` | Disabled |
| API protection | `week3/api_waf.tf` | Disabled |
| Macie sensitive data discovery | `week4/main.tf`, `week4/macie.tf` | Disabled |
| GuardDuty data threats | `week4/guardduty_data_threats.tf` | Shared Project 4 service |
| DLP and privacy | `week4/dlp_controls.tf`, `docs/DLP_AND_PRIVACY.md` | Documentation |
| GDPR/HIPAA/PCI-DSS mapping and audit readiness | `week4/audit_readiness.tf`, `docs/COMPLIANCE_CONTROL_MATRIX.md` | Documentation |
