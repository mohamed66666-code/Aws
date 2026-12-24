# Week 3 - Encryption in Transit, Secrets & API Protection

Separate files cover ACM certificate/DNS validation, Secrets Manager, Parameter
Store SecureString, regional WAF API protection and TLS/VPN design.

All deployments are disabled by default. ACM requires a real domain and Route 53
hosted zone. Secrets Manager and Parameter Store may incur charges/usage costs;
secret values are never hardcoded in source files. WAF requires an integration
with an API Gateway, ALB or other supported regional resource to enforce traffic
inspection.
