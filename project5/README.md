# Project 5: Secure Cloud Applications, DevOps and Compliance by Design

| Week | What is deployed | Folder |
|---|---|---|
| 1 | GitHub OIDC role, pipeline (gitleaks, Semgrep, Checkov, pip-audit, cosign, ZAP) | week1 |
| 2 | REST API, Lambda, Cognito, DynamoDB, WAF, throttling | week2 |
| 3 | ECR, Secrets Manager, ECS cluster; Fargate service (optional) | week3 |
| 4 | AWS Backup, conformance pack, alarm, SNS, dashboard, incident report | week4 |

## Add to the project
Put `project5/` and `project5.tf` beside `main.tf`, then `terraform init`, `terraform plan`, `terraform apply`.

## Test the API (week 2)
1. In the Cognito console create a user with your email, set a permanent password, add it to group `reader`.
2. Get the IdToken (enter your own password):
   `$r = aws cognito-idp initiate-auth --client-id <client_id> --auth-flow USER_PASSWORD_AUTH --auth-parameters "USERNAME=<email>,PASSWORD=<password>" | ConvertFrom-Json`
3. `.\project5\week2\tests\api_tests.ps1 -ApiUrl <project5_api_url> -Token $r.AuthenticationResult.IdToken`

## Pipeline (week 1)
1. Add `project5_github_repository = "owner/repo"` to `terraform.tfvars` and apply.
2. Copy `week1/pipeline/secure-pipeline.yml` to `.github/workflows/`.
3. Set repository variables `AWS_ROLE_ARN`, `ECR_REPOSITORY_URL`, `API_URL` from the Terraform outputs.

## Containers (week 3)
1. Set the secret: `aws secretsmanager put-secret-value --secret-id secure-app/service --secret-string <value>`
2. Let the pipeline push the image (tag = commit SHA).
3. In `terraform.tfvars`: `project5_enable_containers = true` and `project5_image_tag = "<sha>"`, then apply.

## Documents
`docs/THREAT_MODEL.md` and `docs/COMPLIANCE_AND_DR.md`. Test results and screenshots are for the team to record.

## Billable switches (terraform.tfvars)
```hcl
project5_enable_containers         = true   # after the first image is pushed
project5_image_tag                 = "<commit sha>"
project5_enable_runtime_monitoring = true   # GuardDuty Runtime Monitoring
```
GuardDuty creates its own VPC endpoint for the agent; after `terraform destroy`, check for a leftover endpoint and security group.
