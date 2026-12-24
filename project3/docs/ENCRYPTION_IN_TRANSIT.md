# Encryption in Transit & Certificate Inventory

Use ACM-managed public certificates for supported AWS-integrated endpoints.
Require HTTPS/TLS, redirect HTTP to HTTPS where the service supports it, and
maintain an inventory of hostname, certificate ARN, issuer, validation method,
renewal mode, owner and expiration.

VPN/IPSec is covered as a design/control topic; Project 2 contains the hybrid
networking implementation. Avoid duplicating VPN gateways in this project.

Secrets Manager is intended for application credentials requiring managed
lifecycle/rotation workflows. Systems Manager Parameter Store SecureString is
appropriate for encrypted configuration values. Do not put secret values in Git,
Terraform source, plan artifacts or shell history.
