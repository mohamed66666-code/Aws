# Four-project integrated architecture

The root Terraform configuration composes Projects 1–4 in one AWS account and one region. The integration is additive: existing project folders and service files remain separate, while the root passes resource outputs between them.

## Cross-project connections

1. **Project 1 ↔ Project 2 network:** Project 1 VPC `10.40.0.0/16` and Project 2 VPC `10.60.0.0/16` are connected through VPC Peering. Project 2 Week 2 creates the peering and routes in both directions, including Project 1 public and private route tables. Routing does not override Security Groups or NACLs.
2. **Project 2 → Project 3 data tier:** Project 2 private subnet IDs are passed to Project 3 as `db_subnet_ids`, so an optional encrypted RDS deployment is placed in the connected network's private subnets.
3. **Projects 1 + 2 → Project 4 monitoring:** optional central VPC Flow Logs from both project VPCs are delivered to Project 4's central S3 log bucket (`enable_integrated_vpc_flow_logs`, default `false`).
4. **Project 1–3 → Project 4 audit:** Project 4's multi-region CloudTrail captures management events for the account. Optional S3 object-level events for Project 3's data bucket are controlled by `enable_project3_s3_data_events`, default `false`.
5. **Project 1 governance → Project 4 audit:** Project 1's audit role can list/read the central log bucket and decrypt CloudTrail objects with the central KMS key. It is not granted access to Project 3's application-data objects.
6. **Project 4 evidence storage:** the forensic evidence bucket uses Project 4's CloudTrail KMS key for server-side encryption. The EC2 evidence-upload role and report-generator Lambda receive the required KMS permissions.
7. **Project 4 incident response:** the original default-VPC IR target remains in place. An additional IR target can be created in Project 2's public subnet with `enable_integrated_ir_target` (default `false`). The remediation Lambda selects a quarantine SG in the target's own VPC, requests pre-isolation evidence through SSM, then applies isolation. GuardDuty findings can trigger this workflow when `enable_guardduty_auto_response=true`; this also enables GuardDuty and is restricted to the configured IR lab instance IDs.

## Cost and safety controls

- `enable_integrated_vpc_flow_logs = false` by default; delivery and storage may incur charges.
- `enable_project3_s3_data_events = false` by default; CloudTrail data events incur charges.
- `enable_integrated_ir_target = false` by default; enabling it creates an EC2 instance and associated usage charges.
- `enable_guardduty = false` and `enable_guardduty_auto_response = false` by default; GuardDuty usage may incur charges. Auto-response also enables GuardDuty.
- Existing optional features in each project's week folders retain their original switches.
- Project 4 Week 2 threat-detection module remains commented out exactly as supplied. No files under `modules/week2/` were changed.
- Project 2 Week 2 Peering implementation remains unchanged.
- No backend, state key, state migration, or existing VPC/subnet resource identity was intentionally changed. The forensic bucket's default encryption configuration is updated to use the existing central KMS key.

## What must be tested on AWS

A successful Terraform plan/apply alone does not prove live traffic or event delivery. Follow `INTEGRATION_TEST_PLAN.md` to verify peering state/routes, Flow Log delivery, CloudTrail S3 data events, audit-role access/decryption, SSM evidence upload, and quarantine behavior. Peering is non-transitive, and application traffic still requires explicit Security Group/NACL rules.

## تحديث الربط (2026-12-24)

هذا القسم يلغي ما يخالفه أعلاه.

| الربط | ما تم |
|---|---|
| Project 1 ↔ Project 2 | الـ NACLs و Security Groups في المشروعين تسمح الآن بالـ CIDR المقابل (كان الـ peering موجوداً والترافيك مرفوضاً). |
| Project 2 → Project 3 | دور EC2 في Project 2 يقرأ ويكتب في bucket المشروع 3 عبر S3 gateway endpoint. قاعدة البيانات المشفرة (اختيارية) لها SG يقبل من طبقة التطبيق فقط، وتُفعَّل من الـ root بـ `enable_project3_encrypted_rds` و `TF_VAR_project3_db_password`. |
| Project 4 (احتواء → تقرير) | Lambda العزل ترسل الآن حدث `ContainmentCompleted` فيعمل مولّد تقرير ما بعد الحادث. |
| مفاتيح الربط | `enable_integrated_vpc_flow_logs` و `enable_project3_s3_data_events` و `enable_integrated_ir_target` أصبحت `true` افتراضياً (لها تكلفة). GuardDuty ما زال `false`. |

أزيل `depends_on` على مستوى الـ modules في `main.tf` لأنه يؤجل قراءة الـ data sources وقد يسبب إعادة إنشاء bucket الأدلة.
