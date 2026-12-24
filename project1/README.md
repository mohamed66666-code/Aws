# المشروع 1: الحوكمة والهوية والشبكة الأساسية

يجهّز أساس حساب AWS: ميزانية، هوية وصلاحيات، وشبكة مقسمة.

**دليل الحالة:** ✅ منشور واتأكدنا إنه شغال · 🟢 منشور ولسه ما اتجربش وظيفياً · ⚪ موجود في الكود ومقفول (ما اتجربش) · 📄 توثيق وتصميم فقط

## اللي بيعمله

| الأسبوع | المكوّن | الحالة | يتفعّل بـ |
|---|---|---|---|
| 1 | AWS Budget (10 دولار افتراضياً) | 🟢 | `budget_limit`، `budget_email` للتنبيه |
| 1 | AWS Organizations وOUs وحسابات | ⚪ | `enable_organizations`، `organization_accounts` |
| 2 | IAM group وroles وpermission boundary | 🟢 | |
| 2 | Password policy للحساب | 🟢 | |
| 2 | IAM Access Analyzer | 🟢 | |
| 2 | مستخدم IAM للمعمل | ⚪ | `enable_iam_user_lab` |
| 2 | IAM Identity Center | 📄 | |
| 3 | VPC `10.40.0.0/16` بأربع subnets وroute tables وIGW | 🟢 | |
| 3 | NACLs وSecurity Group | 🟢 | |
| 3 | S3 Gateway endpoint | 🟢 | `enable_s3_endpoint` |
| 3 | NAT Gateway | ⚪ | `enable_nat_gateway` |
| 3 | VPC Flow Logs خاصة بالمشروع | ⚪ | `enable_flow_logs` |
| 3 | SSM interface endpoints | ⚪ | `enable_ssm_endpoints` |
| 4 | Config rules | ⚪ | `enable_config_rules` (يحتاج Config recorder) |
| 4 | Security Hub | ⚪ | `enable_security_hub` |
| 4 | GuardDuty | ⚪ | `enable_guardduty` |
| 4 | Organization CloudTrail | ⚪ | `enable_org_cloudtrail` |
| 4 | SCP guardrails | ⚪ | `enable_scp_guardrails` |

خيارات Organizations وSCP والـ organization trail تحتاج حساب management في AWS Organizations.

## الربط مع باقي المشاريع
- VPC Peering مع المشروع 2 (الطرق اتأكدنا إنها `active`، ومرور البيانات الفعلي لم يُختبر).
- Flow Logs للشبكة تروح للمشروع 4.
- دور المراجعة (audit) يقرأ السجلات المركزية للمشروع 4.

## المخرجات
`vpc_id`، `vpc_cidr`، `public_subnet_ids`، `private_subnet_ids`، `audit_role_arn`، `permission_boundary_arn`، `budget_name`.

**تنبيه:** الـ password policy إعداد على مستوى الحساب كله، و`destroy` يشيله.

## طريقة التشغيل

### أ) ضمن المشروع الكامل (الطريقة المعتمدة)
من الفولدر الرئيسي:

```bash
terraform init
terraform plan
terraform apply
```

لتفعيل خيار مقفول، أضفه داخل `module "project1"` في `main.tf` (ملف `terraform.tfvars` الرئيسي لا يصل لمتغيرات المشروع مباشرة).

### ب) المشروع لوحده
انسخ فولدر `project1` لمكان **خارج** المستودع، وافتح PowerShell داخل النسخة:

```powershell
Set-Content provider.tf 'provider "aws" { region = "us-east-1" }' -Encoding ascii
```

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

عدّل `terraform.tfvars` ثم:

```powershell
terraform init
```

```powershell
terraform apply
```

وبعد الانتهاء:

```powershell
terraform destroy
```

- الإعداد الافتراضي ينشئ **26 resource** (حسب `terraform plan` بتاريخ 2026-12-24). التشغيل المنفرد اتجرب بـ `plan` فقط، وليس `apply`.
- الـ state هنا محلي داخل النسخة، فلا تمسحها قبل `destroy`.
- **لا تشغّله لوحده والمشروع الكامل منشور في نفس الحساب**، لأن أسماء الموارد ستتعارض.

## المستندات
في [docs](docs): هيكل الحسابات، سياسات IAM، تصميم الشبكة، مراجعة الصلاحيات، والحوكمة.
