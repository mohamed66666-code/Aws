# Network monitoring and incident response

Optional VPC Flow Logs deliver all traffic metadata to a CloudWatch Log Group. Traffic Mirroring is represented separately and requires an existing supported source ENI and mirror target (typically a monitoring appliance/NLB target). Athena workgroup and encrypted S3 results bucket are included for log-query workflow; a production Athena table still needs to be created against the selected Flow Logs format and partition layout.

IR lab runbook:
1. Confirm incident scope and preserve timestamps.
2. Capture instance ID, ENI, subnet, security groups, IAM role, and relevant CloudTrail/Flow Logs.
3. Apply an isolation security group with no unintended ingress/egress; do not terminate the instance.
4. Snapshot attached EBS volumes and record snapshot IDs/tags.
5. Revoke/rotate exposed credentials, preserve relevant logs, and document chain of custody.
6. Restore only after validation and approval.
