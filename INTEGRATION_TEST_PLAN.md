# Four-Project Integration and Verification Plan

This repository is designed as one AWS account / one region deployment. It is not a multi-account Organizations deployment unless Organizations is explicitly enabled and separately configured.

## Integration paths

1. **Project 1 ↔ Project 2 networking:** root module creates VPC peering and routes in both directions. Security groups remain least-privilege; routing does not automatically open application ports.
2. **Project 2 → Project 3 data tier:** Project 2 private subnet IDs are passed to Project 3 for optional encrypted RDS deployment.
3. **Project 1 + Project 2 → Project 4 monitoring:** optional central VPC Flow Logs deliver to the Project 4 central S3 log bucket.
4. **Project 3 → Project 4 monitoring:** optional CloudTrail S3 object data events record access to the Project 3 data bucket.
5. **Project 1 → Project 4 audit:** Project 1 audit role receives S3 list/read and KMS decrypt permissions for central audit logs.
6. **Project 4 incident response:** the existing default-VPC IR target remains unchanged. An additional Project 2 VPC target can be enabled separately. The Lambda chooses a quarantine security group matching the target VPC, invokes the pre-isolation SSM evidence document, then applies isolation. GuardDuty auto-response is opt-in.
7. **Forensic evidence protection:** the evidence bucket uses the Project 4 CloudTrail KMS key when the key ARN is supplied; the EC2 upload role and report Lambda receive the required KMS permissions.

## Optional integration switches

- `enable_integrated_vpc_flow_logs`: enables central Flow Logs for Project 1 and Project 2; S3 delivery/storage charges may apply.
- `enable_project3_s3_data_events`: enables CloudTrail object-level events for the Project 3 bucket; data-event charges apply.
- `enable_integrated_ir_target`: creates an additional EC2 instance in Project 2 public subnet; EC2/EBS/data charges may apply.
- `enable_guardduty`: enables the Project 1 GuardDuty detector; usage may incur charges.
- `enable_guardduty_auto_response`: creates a GuardDuty EventBridge trigger. This toggle also enables GuardDuty. The Lambda is restricted to the dedicated IR target instance IDs; test the manual workflow before enabling automatic response.

## Before deployment

1. Run `terraform fmt -recursive` and `terraform validate`.
2. Review `terraform plan` carefully. Do not apply any plan that unexpectedly destroys or replaces existing resources.
3. Verify VPC peering is `active` and routes exist in both VPCs.
4. If Flow Logs are enabled, generate traffic and confirm objects arrive under `vpc-flow-logs/` in the central bucket.
5. If S3 data events are enabled, access a test object in the Project 3 bucket and confirm the event appears in CloudTrail.
6. Assume the Project 1 audit role and verify it can list/read central logs and decrypt CloudTrail objects.
7. If the integrated IR target is enabled, verify it is Online in Systems Manager.
8. Send a test custom EventBridge event to the isolation rule and confirm evidence is uploaded before the instance is quarantined.
9. Enable GuardDuty auto-response only after the manual test passes; use a controlled lab finding, not a production workload.

## Important limits

Terraform can provision the integrations, but a successful `terraform apply` is not proof that log delivery, SSM command execution, IAM assumption, or incident isolation works. Those require the runtime checks above. The default settings keep cost-sensitive add-ons disabled.
