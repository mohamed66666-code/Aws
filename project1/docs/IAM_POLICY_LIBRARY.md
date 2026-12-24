# IAM baseline and policy library

## Core rules
- Prefer federation and temporary role sessions; avoid long-lived access keys.
- Separate human roles (administrator, security auditor, developer, read-only) and workload roles.
- Require MFA for privileged role assumption; scope trust to exact account/role principals.
- Use permissions boundaries as a maximum permission ceiling, not as a grant of permissions.
- Review wildcard actions/resources and service-linked roles before production.

## Identity policy vs resource policy
Identity-based policies attach to users, groups or roles and describe what that identity can do. Resource-based policies attach to a resource (for example S3 bucket, KMS key, SQS queue) and identify principals allowed to access it. Cross-account access often requires both a trusting resource/account policy and permission for the caller to invoke the action. Explicit Deny overrides Allow; SCPs set organization-level maximum permissions and do not grant permissions.

## Example least-privilege S3 read policy (replace bucket and prefix)
```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Sid": "ReadOnePrefix",
    "Effect": "Allow",
    "Action": ["s3:GetObject"],
    "Resource": "arn:aws:s3:::REPLACE_BUCKET/reports/*"
  }, {
    "Sid": "ListOnlyReportsPrefix",
    "Effect": "Allow",
    "Action": ["s3:ListBucket"],
    "Resource": "arn:aws:s3:::REPLACE_BUCKET",
    "Condition": {"StringLike": {"s3:prefix": ["reports/*", "reports/"]}}
  }]
}
```

The Terraform permission boundary is an intentionally narrow example, not a universal developer policy. Add required actions only after AccessDenied analysis and review.
