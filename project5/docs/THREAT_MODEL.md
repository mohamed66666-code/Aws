# Secure SDLC and threat model

## SDLC gates
Design (this threat model) -> code review -> gitleaks, Semgrep, Checkov, pip-audit -> build, ECR scan, cosign signature -> deploy (terraform plan review) -> ZAP DAST -> monitoring.

## STRIDE
| Threat | Example | Control |
|---|---|---|
| Spoofing | Forged or stolen token | Cognito authorizer, optional TOTP MFA |
| Tampering | Injection in body | JSON schema validation, regex check, WAF SQLi and common rules |
| Repudiation | User denies an action | API access logs with user id, CloudTrail |
| Information disclosure | Reading another user's notes | Partition key is the caller id (ABAC) |
| Denial of service | Request flood | Stage throttling, WAF rate rule |
| Elevation of privilege | Reader deletes data | Cognito group check (RBAC), least-privilege IAM |

## Secure coding checklist
- [ ] No secrets in code or Terraform variables
- [ ] All input validated, unknown fields rejected
- [ ] IAM actions and resources are explicit
- [ ] Errors do not return stack traces
- [ ] Dependencies pinned and audited
- [ ] Container runs as non-root with a read-only filesystem

## Secrets management
GitHub uses OIDC (no access keys). The service secret lives in Secrets Manager and is injected by ECS. Set it once:
`aws secretsmanager put-secret-value --secret-id secure-app/service --secret-string <value>`
