# المشروع 5: أمن التطبيقات وDevSecOps والامتثال

تطبيق ملاحظات (API) محمي، مع pipeline أمني، وامتثال واستمرارية.

**دليل الحالة:** ✅ منشور واتأكدنا إنه شغال · 🟢 منشور ولسه ما اتجربش وظيفياً · ⚪ موجود في الكود ومقفول (ما اتجربش) · 📄 توثيق وتصميم فقط

## اللي بيعمله

| الأسبوع | المكوّن | الحالة |
|---|---|---|
| 1 | دخول GitHub على AWS عبر OIDC | ✅ |
| 1 | pipeline: ‏scan ثم build وpush وتوقيع ثم DAST | ✅ المراحل الثلاث نجحت |
| 2 | REST API وLambda وDynamoDB وCognito | ✅ |
| 2 | WAF ضد SQL injection وXSS | ✅ |
| 2 | صلاحيات `reader` | ✅ |
| 2 | صلاحيات `admin` وقواعد صاحب البيانات | 🟢 |
| 3 | ECR وECS cluster وSecrets Manager | 🟢 |
| 3 | خدمة Fargate مع X-Ray | ⚪ `project5_enable_containers` |
| 3 | GuardDuty Runtime Monitoring | ⚪ `project5_enable_runtime_monitoring` |
| 4 | AWS Backup (لم تُجرّب الاستعادة) | 🟢 |
| 4 | conformance pack وdashboard | 🟢 |
| 4 | إنذار WAF وتقرير الحادث، وتنبيه البريد | 🟢 |

## الملفات
- `week1/`: دور OIDC وملف الـ pipeline.
- `week2/`: الـ API وCognito وLambda وWAF، والاختبارات في `tests/`.
- `week3/`: التطبيق والـ Dockerfile وECS.
- `week4/`: الـ backup والمراقبة والامتثال.
- `scripts/`: اختبار الـ API وجمع الأدلة.

## طريقة التشغيل
المشروع 5 يعتمد على المشاريع 1 إلى 4 (الشبكة، bucket البيانات، Lambda التقرير، AWS Config). نشره مع ما يعتمد عليه من الفولدر الرئيسي:

```powershell
terraform apply "-target=module.project5"
```

الخطة وقت التجربة: 75 resource (بـ `plan` فقط). للمشروع الكامل استخدم `terraform apply` بدون `-target`.

قبلها اكتب في `terraform.tfvars`:

```hcl
project5_github_repository = "owner/repo"
```

لو GitHub يرسل أرقاماً في الهوية فالصيغة `owner@OWNER_ID/repo@REPO_ID`.

### الـ pipeline
1. الملف موجود في `.github/workflows/secure-pipeline.yml`.
2. أضف متغيرات GitHub: ‏`AWS_ROLE_ARN` و`ECR_REPOSITORY_URL` و`API_URL` من `terraform output`.
3. اعمل `push` على `main`.

### اختبار الـ API

```powershell
powershell -ExecutionPolicy Bypass -File .\project5\scripts\test_project5.ps1
```

المتوقع 8 `PASS`.

### الـ containers (اختياري وبتكلفة)

```powershell
aws secretsmanager put-secret-value --region us-east-1 --secret-id secure-app/service --secret-string (Read-Host "Secret value")
```

ثم في `terraform.tfvars` ضع `project5_enable_containers = true` و`project5_image_tag = "<commit-sha>"` وشغّل `terraform apply`.

## المستندات
في [docs](docs). ملفا `SECURITY_REPORT.md` و`RESILIENCE_TEST.md` قوالب فيها خانات تحتاج تعبئة بنتائج الاختبار.

## ملاحظات
- Checkov تنبيه فقط ولا يوقف الـ pipeline.
- بعد `destroy` راجع أي VPC endpoint أنشأه GuardDuty لو كان مفعّلاً.
