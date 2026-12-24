# Identity Center, SSO, ADFS and cross-account lab

## AWS IAM Identity Center / SSO design
1. Choose identity source: Identity Center directory, external SAML 2.0 IdP, or supported AD integration.
2. Define groups (PlatformAdmins, SecurityAuditors, Developers, ReadOnly) in the authoritative directory.
3. Create permission sets with least privilege, session duration and MFA/conditional-access requirements.
4. Assign groups to accounts/OUs; use delegated administration where appropriate.
5. Provision users/groups, test login, role selection, session expiry and offboarding.
6. Export assignments and review quarterly or after role changes.

## ADFS / federation concepts
AD FS acts as a SAML identity provider. Establish trust between the IdP metadata/certificate and IAM/Identity Center; map claims (subject, groups/roles) to AWS permission sets/roles. Protect signing certificates, monitor expiration, require MFA at the IdP, validate audience/recipient/issuer, and test certificate rollover. OIDC is commonly used for application/workload federation; SAML is common for enterprise workforce SSO.

## Cross-account access lab
- Account A (caller) assumes a role in Account B (target).
- Target role trust policy names the exact Account A principal and requires MFA.
- Target role attaches only the required policy (the sample uses ReadOnlyAccess for a controlled lab).
- Caller must also have `sts:AssumeRole` permission for the target role ARN.
- Test with `aws sts assume-role`, export temporary credentials securely, run a harmless read-only command, then allow the session to expire. Never paste credentials into reports.

Evidence template:
| Item | Evidence |
|---|---|
| Caller account / role | Fill after deployment; redact account IDs |
| Target role ARN | Fill after deployment |
| MFA verified | Screenshot/CLI evidence, redact identifiers |
| AssumeRole result | Redacted command output |
| Least privilege test | Allowed read action + denied out-of-scope action |
| Reviewer/date | Name or team alias and date |

A true cross-account test requires a second AWS account. `trusted_account_id` is optional; leave null if you do not have one. Identity Center is documented, not automatically configured by this package.
