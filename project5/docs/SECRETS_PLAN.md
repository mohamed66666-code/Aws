# Secrets management plan
| Secret | Where | Access | Rotation |
|---|---|---|---|
| AWS credentials for CI | None stored; GitHub OIDC | main branch of one repository | Short-lived per run |
| Service secret `secure-app/service` | Secrets Manager | ECS execution role only | Manual every 90 days, then redeploy the service |
| DAST token | GitHub secret `DAST_TOKEN` | DAST job | Expires after 1 hour |
| User passwords | Cognito | Never handled by the app | Cognito policy, optional TOTP MFA |

Rules: nothing in code, tfvars or state; gitleaks runs on every push; authorization header is redacted in WAF logs.
