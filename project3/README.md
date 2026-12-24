# المشروع 3: حماية البيانات والتشفير والخصوصية

تخزين آمن للبيانات، مع خيارات للتشفير وإدارة الأسرار واكتشاف البيانات الحساسة.

**دليل الحالة:** ✅ منشور واتأكدنا إنه شغال · 🟢 منشور ولسه ما اتجربش وظيفياً · ⚪ موجود في الكود ومقفول (ما اتجربش) · 📄 توثيق وتصميم فقط

## اللي بيعمله

| الأسبوع | المكوّن | الحالة | يتفعّل بـ |
|---|---|---|---|
| 1 | S3 bucket: تشفير، versioning، lifecycle، منع الوصول العام، bucket policy | ✅ | |
| 1 | S3 Access Point | ⚪ | `enable_access_point` |
| 1 | Access Analyzer | ⚪ | `enable_access_analyzer` |
| 2 | KMS key وتشفير الـ bucket به | ⚪ | `enable_kms` |
| 2 | EBS مشفر | ⚪ | `enable_encrypted_ebs` |
| 2 | DynamoDB مشفر | ⚪ | `enable_dynamodb` |
| 2 | Glacier vault | ⚪ | `enable_glacier_vault` |
| 2 | RDS مشفر | ⚪ | `enable_encrypted_rds`، `db_subnet_ids`، `db_password` |
| 3 | ACM certificate | ⚪ | `enable_acm_certificate`، `domain_name`، `route53_zone_id` |
| 3 | Secrets Manager | ⚪ | `enable_secret` |
| 3 | Parameter Store | ⚪ | `enable_secure_parameter`، `secure_parameter_value` |
| 3 | WAF للـ API | ⚪ | `enable_api_waf` |
| 4 | Macie ومهمة الفحص | ⚪ | `enable_macie`، `enable_macie_job` |
| - | DLP وCloudHSM والامتثال | 📄 | |

في المشروع الكامل، RDS يتفعّل بـ `enable_project3_encrypted_rds` و`project3_db_password` من `terraform.tfvars`.

## الربط مع باقي المشاريع
- المشروع 2 يقرأ ويكتب في الـ bucket.
- المشروع 4 يسجل عمليات الملفات عبر CloudTrail.
- الـ API في المشروع 5 يصدّر البيانات إليه.

## المخرجات
`data_bucket_name`، `data_bucket_arn`، `kms_key_arn`، `acm_certificate_arn`.

**تنبيه:** `destroy` يقف لو الـ bucket فيه ملفات. احفظ ما تحتاجه ثم احذف كل الـ versions.

## طريقة التشغيل

### أ) ضمن المشروع الكامل (الطريقة المعتمدة)
من الفولدر الرئيسي:

```bash
terraform init
terraform plan
terraform apply
```

لتفعيل خيار مقفول، أضفه داخل `module "project3"` في `main.tf` (ملف `terraform.tfvars` الرئيسي لا يصل لمتغيرات المشروع مباشرة).

### ب) المشروع لوحده
انسخ فولدر `project3` لمكان **خارج** المستودع، وافتح PowerShell داخل النسخة:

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

- الإعداد الافتراضي ينشئ **7 resource** (حسب `terraform plan` بتاريخ 2026-12-24). التشغيل المنفرد اتجرب بـ `plan` فقط، وليس `apply`.
- الـ state هنا محلي داخل النسخة، فلا تمسحها قبل `destroy`.
- **لا تشغّله لوحده والمشروع الكامل منشور في نفس الحساب**، لأن أسماء الموارد ستتعارض.

## المستندات
في [docs](docs): تصنيف البيانات، مصفوفة الامتثال، مفاتيح KMS، DLP، وسجل المخاطر.
