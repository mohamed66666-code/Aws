# Data Classification & Lifecycle Standard

## Classification levels

| Level | Examples | Minimum handling |
|---|---|---|
| Public | Published website assets | Integrity controls; approved publication |
| Internal | Operational documents | Authenticated access; encryption at rest and transit |
| Confidential | Customer records, internal exports | Least privilege, encryption, access review, audit trail |
| Restricted | Credentials, keys, regulated personal data | No source-code secrets, tightly scoped access, rotation, monitoring, retention limits |

## Lifecycle

1. Creation/collection: document purpose, owner, source and lawful basis.
2. Storage: choose approved S3/database location, classify data and apply encryption.
3. Use: restrict identities and workloads; use TLS and temporary credentials.
4. Sharing: use explicit bucket/access-point policies and time-bounded access.
5. Archive: apply approved retention and Glacier storage where justified.
6. Destruction: define retention expiry, legal holds and verified deletion procedures.

The S3 baseline in Week 1 enables versioning, public-access blocking, HTTPS-only
access and noncurrent-version expiration. Review retention requirements before
using lifecycle expiration in production.
