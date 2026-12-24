# Week 2 - Encryption at Rest & Key Management

Separate service files cover KMS keys/policies, grants design, S3 SSE-KMS,
encrypted EBS, DynamoDB, RDS and Glacier Vault.

KMS, EBS, DynamoDB, RDS and Glacier are disabled by default. RDS is billable
and requires two subnet IDs plus a password. CloudHSM is a concepts/design
deliverable only because a running CloudHSM cluster is expensive.
