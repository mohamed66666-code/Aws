# KMS Key Hierarchy & Operations

Recommended hierarchy:
- AWS-owned/AWS-managed keys for low-customization workloads where appropriate.
- Customer-managed symmetric KMS keys for controlled data domains.
- Separate keys by environment and sensitivity boundary when justified.
- Key administrators and key users should be separate IAM principals.

Operational controls:
- Enable automatic rotation where supported and appropriate.
- Review key policy and grants regularly.
- Log key usage through CloudTrail (shared logging foundation).
- Define disablement, deletion waiting period, recovery and incident procedures.
- Never delete a key while encrypted data still depends on it.

CloudHSM is a dedicated hardware security module service and is treated as a
design topic here; a live cluster is not created because of significant cost and
operational requirements.
