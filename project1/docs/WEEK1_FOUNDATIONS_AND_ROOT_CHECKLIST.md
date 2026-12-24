# Week 1 study and security checklist

## AWS global infrastructure
- Region: independent geographic area; select near users and required services, while considering data residency.
- Availability Zone: isolated location within a Region; deploy resilient workloads across at least two AZs.
- Edge locations/Points of Presence: support edge delivery and DNS services such as CloudFront/Route 53.
- Record chosen Region, AZ names, service availability, data residency and recovery requirements.

## Shared Responsibility Model
AWS is responsible for security **of** the cloud (facilities, hardware, foundational infrastructure and managed-service components). The customer is responsible for security **in** the cloud: identities, data classification, access configuration, guest OS/application patching where applicable, network rules, encryption choices and logging. Responsibility varies by service abstraction (EC2 vs managed services).

## Pricing, support and Well-Architected
Review the AWS Pricing Calculator before deployment; inspect service pricing dimensions (hourly, requests, storage, data processing/transfer, log ingestion). Select support based on operational requirements and current AWS plans. Apply Well-Architected pillars: Operational Excellence, Security, Reliability, Performance Efficiency, Cost Optimization and Sustainability. Record trade-offs and review the AWS Well-Architected Framework for the selected workload.

## Root account lockdown — manual console checklist
- [ ] Use a unique root email and strong unique password; store credentials in an approved password manager.
- [ ] Enable MFA on root (prefer phishing-resistant hardware/passkey options where supported); register recovery method securely.
- [ ] Remove/verify absence of root access keys; do not create root access keys.
- [ ] Enable alternate contacts and accurate billing/security/operations contacts.
- [ ] Enable account-level security notifications and monitor root sign-in events.
- [ ] Use IAM Identity Center or roles for daily work; do not use root for routine administration.
- [ ] Review account security and billing contacts periodically.

## Evidence
Capture (redact email/account identifiers) Organizations overview, OU/account tree, Budget threshold/notifications, root MFA status, and cost estimate. Never include passwords, secret keys, recovery codes or full account identifiers in screenshots.
