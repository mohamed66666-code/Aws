# Architecture

## Secure pipeline
```mermaid
flowchart LR
  Dev --> GitHub --> Scan[gitleaks, Semgrep, Checkov, pip-audit]
  Scan --> Build[Build image] --> ECR[ECR scan] --> Sign[cosign sign] --> DAST[ZAP DAST]
  GitHub -- OIDC --> Role[IAM pipeline role]
```

## Serverless API and microservice
```mermaid
flowchart LR
  User --> Cognito
  User --> WAF --> APIGW[API Gateway] --> Lambda --> DDB[DynamoDB]
  Lambda --> S3[Project 3 bucket]
  VPC[Project 1 and 2 VPCs] --> ECS[ECS Fargate + X-Ray sidecar]
  ECS --> SM[Secrets Manager]
  GD[GuardDuty Runtime Monitoring] --> ECS
  WAF --> Alarm --> SNS
  Alarm --> Report[Project 4 report Lambda]
  DDB --> Backup[AWS Backup]
```
