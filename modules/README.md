# المشروع 4: كشف التهديدات والاستجابة للحوادث والتحقيق الجنائي

**LOG → ANALYZE → INVESTIGATE → CONTAIN → PRESERVE → REPORT**

**دليل الحالة:** ✅ منشور واتأكدنا إنه شغال · 🟢 منشور ولسه ما اتجربش وظيفياً · ⚪ موجود في الكود ومقفول (ما اتجربش) · 📄 توثيق وتصميم فقط

## اللي بيعمله

| المرحلة | المكوّن | الحالة |
|---|---|---|
| week1 | CloudTrail متعدد المناطق بتشفير KMS | ✅ |
| week1 | VPC Flow Logs إلى S3 | ✅ |
| week1 | AWS Config، وS3 access logs، وGlue وAthena، وإنذار الوصول المرفوض | 🟢 |
| week1 | ALB للسجلات فقط (بدون listener) | 🟢 |
| week2 | GuardDuty وDetective وInspector وMacie وSecurity Hub | ⚪ الاستدعاء معلّق في `main.tf` |
| week3 | سيرفرين تجريبيين متصلين بـ SSM | ✅ |
| week3 | مستخدم IAM وS3 لمحاكاة الهجوم | 🟢 |
| week3 | سكربت `containment_forensics.sh` | 🟢 لم يُشغّل |
| week3/enhancement | bucket الأدلة، جمع معلومات النظام، Lambda التقرير | 🟢 |
| week4 | Lambda العزل وقاعدة EventBridge ومجموعة العزل | 🟢 الكود اتجرب محلياً، والعزل على AWS لم يُختبر |
| week4 | SSM runbook لأخذ EBS snapshots | 🟢 |
| week4 | العزل التلقائي من GuardDuty | ⚪ `enable_guardduty_auto_response` |

## كيف يعمل
- **العزل:** حدث `IsolateEC2` ← Lambda ← جمع الأدلة عبر SSM ← مجموعة عزل بلا قواعد دخول أو خروج.
- **التقرير:** حدث `ContainmentCompleted` ← Lambda ← تقرير Markdown في `reports/` داخل bucket الأدلة.

## طريقة التشغيل
هذا المشروع مبني على الشبكات في المشروع 1 و2 وبيانات المشروع 3، ولا يعمل منفصلاً عنها. من الفولدر الرئيسي، لنشره مع ما يعتمد عليه فقط (بدون المشروع 5):

```powershell
terraform apply "-target=module.week1_logging" "-target=module.week3_incident_response" "-target=module.week3_enhancement" "-target=module.week4_automation"
```

الخطة وقت التجربة: 80 resource (بـ `plan` فقط). يلزم وجود Default VPC في الـ region.

### المتغيرات (`terraform.tfvars`)

| المتغير | الافتراضي |
|---|---|
| `enable_integrated_vpc_flow_logs` | `true` |
| `enable_project3_s3_data_events` | `true` |
| `enable_integrated_ir_target` | `true` |
| `enable_guardduty` | `false` |
| `enable_guardduty_auto_response` | `false` |

## تجربة العزل
يقطع شبكة السيرفر، فاستخدم سيرفر المعمل فقط. الـ ID من `terraform output integrated_ir_target_instance_id`:

```bash
aws events put-events --region us-east-1 --entries '[{"Source":"depi.ir.containment","DetailType":"IsolateEC2","Detail":"{\"instance_id\":\"<instance-id>\"}"}]'
```

ثم تأكد من EC2 أن مجموعة الأمان تغيّرت.

## الحدود
- جمع المعلومات لا يشمل RAM dump.
- مسار العزل ومسار التقرير منفصلان.
- لا يوجد ربط مع Security Hub.
