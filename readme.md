# AWS Secure Cloud Platform

مشروع التخرج ضمن **Digital Egypt Pioneers**: منصة أمنية على AWS من خمسة مشاريع، مبنية بالكامل بـ **Terraform** ومربوطة ببعضها في نشر واحد (حساب واحد، region `us-east-1`، وstate واحد).

## المحتويات

1. [نظرة عامة](#1-نظرة-عامة)
- [حالة المشروع: الشغال وغير الشغال](#حالة-المشروع-الشغال-وغير-الشغال)
2. [المعمارية](#2-المعمارية)
3. [الربط بين المشاريع](#3-الربط-بين-المشاريع)
4. [المشروع 1: الحوكمة والشبكة](#4-المشروع-1-الحوكمة-والهوية-والشبكة-الأساسية)
5. [المشروع 2: أمن الشبكات](#5-المشروع-2-أمن-الشبكات)
6. [المشروع 3: حماية البيانات](#6-المشروع-3-حماية-البيانات)
7. [المشروع 4: كشف التهديدات والاستجابة](#7-المشروع-4-كشف-التهديدات-والاستجابة-للحوادث)
8. [المشروع 5: أمن التطبيقات وDevSecOps](#8-المشروع-5-أمن-التطبيقات-وdevsecops)
9. [المتطلبات والإعدادات](#9-المتطلبات-والإعدادات)
10. [النشر](#10-النشر)
11. [الاختبار](#11-الاختبار)
12. [حل المشاكل](#12-حل-المشاكل)
13. [التكلفة والتنظيف](#13-التكلفة-والتنظيف)
14. [هيكل المستودع](#14-هيكل-المستودع)
15. [الحدود الحالية](#15-الحدود-الحالية)

## 1. نظرة عامة

| # | المشروع | الهدف | الفولدر |
|---|---|---|---|
| 1 | الحوكمة والهوية | أساس الحساب: IAM وشبكة مقسمة وميزانية | [`project1/`](project1/README.md) |
| 2 | أمن الشبكات | عزل الطبقات والربط بين الشبكات وحماية الأطراف | [`project2/`](project2/README.md) |
| 3 | حماية البيانات | تشفير البيانات وتصنيفها والتحكم في الوصول | [`project3/`](project3/README.md) |
| 4 | كشف التهديدات والاستجابة | تسجيل وتحليل وعزل وأدلة وتقارير | [`modules/`](modules/README.md) |
| 5 | أمن التطبيقات | تطبيق آمن وpipeline وامتثال واستمرارية | [`project5/`](project5/README.md) |

لكل مشروع ملف README مستقل (من الروابط في الجدول) يشرح مكوناته وحالتها وطريقة تشغيله.

## حالة المشروع: الشغال وغير الشغال

الحالة حسب آخر تجربة بتاريخ 2026-12-24. "منشور" معناها وقت تشغيل `terraform apply`، وبعد `destroy` لا يبقى شيء يعمل على AWS.

### ✅ منشور واتأكدنا إنه شغال
| الجزء | الدليل |
|---|---|
| API المشروع 5 مع Cognito وWAF | 8 اختبارات من 8 نجحت |
| الـ pipeline | `scan` و`build-sign-push` و`dast` نجحت |
| VPC Peering والطرق | الحالة `active` في الاتجاهين |
| CloudTrail وVPC Flow Logs | التسجيل شغال والتسليم ناجح |
| سيرفرات الاستجابة | `Online` في SSM |

### 🟢 منشور ولسه ما اتجربش وظيفياً
- مرور البيانات الفعلي بين شبكتي المشروع 1 و2.
- عزل السيرفر وتقرير الحادث وأخذ snapshots.
- استعلامات Athena، وتسجيل عمليات ملفات المشروع 3.
- استعادة AWS Backup، ونتائج الـ conformance pack، وتنبيه البريد.

### ⚪ موجود في الكود ومقفول
- `modules/week2`: ‏GuardDuty وDetective وInspector وMacie وSecurity Hub.
- حاويات Fargate وRuntime Monitoring.
- NAT وALB وRDS وVPN وTransit Gateway وCloudFront.
- KMS وSecrets وMacie في المشروع 3.
- Organizations وSCP في المشروع 1.

### 📄 توثيق فقط
Direct Connect وGlobal Accelerator وCloudHSM وIdentity Center.

## 2. المعمارية

```mermaid
flowchart TB
  Dev((Developer)) --> GH[GitHub Actions]
  User((User)) --> WAF[AWS WAF]
  subgraph P5[Project 5 - Application]
    API[API Gateway + Cognito] --> L[Lambda]
    L --> DB[(DynamoDB)]
    ECR[ECR] --> ECS[ECS Fargate - optional]
    BK[AWS Backup] -.-> DB
  end
  GH -->|OIDC| ECR
  WAF --> API
  subgraph NET[Projects 1 and 2 - Network]
    V1[Project 1 VPC 10.40.0.0/16] <-->|VPC Peering| V2[Project 2 VPC 10.60.0.0/16]
  end
  ECS -.-> V2
  L --> D[(Project 3 data bucket)]
  subgraph P4[Project 4 - Detection and Response]
    T[CloudTrail + Flow Logs + Config] --> S[(Central logs)] --> A[Athena]
    I[Isolation Lambda] --> SSM[SSM evidence] --> E[(Evidence bucket)]
    R[Report Lambda] --> E
  end
  NET --> T
  D -. object events .-> T
  WAF -. alarm .-> R
```

## 3. الربط بين المشاريع

| من | إلى | الربط |
|---|---|---|
| 1 | 2 | VPC Peering بطرق في الاتجاهين، والسماح للشبكة المقابلة في NACLs وSecurity Groups |
| 2 | 3 | دور EC2 في المشروع 2 يقرأ ويكتب في bucket البيانات |
| 2 | 3 | قاعدة RDS المشفرة (اختيارية) تنشأ في الـ private subnets للمشروع 2 |
| 1، 2 | 4 | VPC Flow Logs إلى السجلات المركزية |
| 3 | 4 | CloudTrail يسجل عمليات الملفات في bucket البيانات |
| 1 | 4 | دور المراجعة (audit) يقرأ السجلات المركزية ويفك تشفيرها |
| 4 | 2 | سيرفر استجابة تجريبي داخل شبكة المشروع 2، ومجموعة عزل في نفس الـ VPC |
| 5 | 2 | خدمة ECS تعمل داخل شبكة المشروع 2 (عند تفعيل الـ containers) |
| 5 | 3 | الـ API يصدّر البيانات إلى bucket المشروع 3 |
| 5 | 4 | إنذار الـ WAF يشغّل Lambda تقرير الحادث، والـ conformance pack يعتمد على AWS Config |

مراجع: [INTEGRATION_ARCHITECTURE.md](INTEGRATION_ARCHITECTURE.md) و[INTEGRATION_TEST_PLAN.md](INTEGRATION_TEST_PLAN.md).

## 4. المشروع 1: الحوكمة والهوية والشبكة الأساسية

| الأسبوع | الموضوع | المحتوى |
|---|---|---|
| 1 | أساس الحساب | AWS Budget، وAWS Organizations وOUs (اختياري) |
| 2 | الهوية | IAM groups وroles وpolicies، password policy، Access Analyzer |
| 3 | الشبكة | VPC بأربع subnets، route tables، NACLs، Security Group، S3 endpoint، NAT وFlow Logs (اختياري) |
| 4 | الرقابة | Security Hub وGuardDuty وConfig rules وCloudTrail وSCP (اختياري) |

المستندات في [project1/docs](project1/docs): هيكل الحسابات، مكتبة سياسات IAM، تصميم الشبكة، مراجعة الصلاحيات، والحوكمة والامتثال.

## 5. المشروع 2: أمن الشبكات

| الأسبوع | الموضوع | المحتوى |
|---|---|---|
| 1 | الشبكة متعددة الطبقات | VPC، public وprivate subnets، NACLs، Security Groups، وEC2 وALB وRDS وNAT (اختياري) |
| 2 | الاتصال | VPC Peering مفعّل، وTransit Gateway وSite-to-Site VPN وClient VPN وinterface endpoints (اختياري) |
| 3 | حماية الأطراف | S3 origin خاص ومشفر، وCloudFront وWAF وShield وRoute 53 (اختياري) |
| 4 | المراقبة | Athena workgroup وlog group، وFlow Logs وTraffic Mirroring (اختياري) |

المستندات في [project2/docs](project2/docs): معمارية الشبكة، الاتصال الهجين، أمن الأطراف، والمراقبة والاستجابة.

## 6. المشروع 3: حماية البيانات

| الأسبوع | الموضوع | المحتوى |
|---|---|---|
| 1 | تخزين آمن | S3 بتشفير وversioning وlifecycle ومنع الوصول العام وbucket policy، وAccess Point (اختياري) |
| 2 | التشفير | KMS وEBS وRDS وDynamoDB وGlacier (اختياري) |
| 3 | الأسرار والنقل | Secrets Manager وParameter Store وACM وWAF (اختياري) |
| 4 | اكتشاف البيانات الحساسة | Amazon Macie (اختياري) |

المستندات في [project3/docs](project3/docs): تصنيف البيانات، مصفوفة الامتثال (GDPR وHIPAA وPCI DSS)، هيكل مفاتيح KMS، DLP، وسجل المخاطر.

## 7. المشروع 4: كشف التهديدات والاستجابة للحوادث

**LOG → ANALYZE → INVESTIGATE → CONTAIN → PRESERVE → REPORT**

| المرحلة | المحتوى |
|---|---|
| Week 1 | CloudTrail متعدد المناطق بتشفير KMS، AWS Config، VPC Flow Logs، ALB وS3 access logs، Athena وGlue، وإنذار لمحاولات الوصول المرفوضة |
| Week 2 | GuardDuty وDetective وInspector وMacie وSecurity Hub: الكود موجود في `modules/week2` **لكن استدعاءه معلّق** |
| Week 3 | سيرفر محاكاة، جمع معلومات النظام عبر SSM قبل العزل، وسكربت `containment_forensics.sh` |
| Week 3+ | bucket للأدلة، وLambda لتقرير ما بعد الحادث |
| Week 4 | SOAR: EventBridge وLambda للعزل، وSSM runbook لأخذ EBS snapshots |

### مسار العزل
حدث `IsolateEC2` (المصدر `depi.ir.containment`) ← Lambda ← طلب جمع الأدلة عبر SSM ← نقل السيرفر إلى مجموعة عزل بلا قواعد دخول أو خروج.

### مسار التقرير
حدث `ContainmentCompleted` ← Lambda ← تقرير Markdown في فولدر `reports/` داخل bucket الأدلة.

الرد التلقائي على GuardDuty متاح بالمتغير `enable_guardduty_auto_response` ومقفول افتراضياً.

## 8. المشروع 5: أمن التطبيقات وDevSecOps

| الأسبوع | الموضوع | المحتوى |
|---|---|---|
| 1 | SDLC آمن | pipeline على GitHub Actions، ودخول AWS عبر OIDC من غير مفاتيح محفوظة |
| 2 | أمن الـ API | REST API وLambda وCognito وDynamoDB، وWAF وthrottling وتحقق من المدخلات |
| 3 | الـ containers والأسرار | ECR بـ tags ثابتة، Secrets Manager، ECS cluster، وFargate مع X-Ray (اختياري)، وGuardDuty Runtime Monitoring (اختياري) |
| 4 | الامتثال والاستمرارية | AWS Backup، conformance pack، إنذار وSNS وdashboard |

**الصلاحيات:** مجموعتان `admin` و`reader`، مع قواعد حسب الدور (RBAC) وحسب صاحب البيانات (ABAC). إنشاء المستخدمين للـ admin فقط.

**مراحل الـ pipeline:**
1. `scan`: ‏gitleaks للأسرار، Semgrep للكود، Checkov للبنية (تنبيه فقط)، pip-audit للمكتبات.
2. `build-sign-push`: بناء الـ image ورفعها على ECR وتوقيعها بـ cosign (على `main` فقط).
3. `dast`: فحص OWASP ZAP للـ API.

المستندات في [project5/docs](project5/docs): المعمارية، نموذج التهديدات، الامتثال والتعافي، خطة الأسرار، تقرير الأمان، اختبار التحمل، والدروس المستفادة.

## 9. المتطلبات والإعدادات

- Terraform وAWS CLI وGit، وبيانات دخول AWS بالصلاحيات اللازمة.
- الـ backend في `backend.tf` يشير إلى S3 bucket موجود مسبقاً. للنشر على حساب آخر غيّر اسمه.

### المتغيرات الرئيسية

| المتغير | الافتراضي | الوظيفة |
|---|---|---|
| `enable_integrated_vpc_flow_logs` | `true` | Flow Logs لشبكتي المشروع 1 و2 |
| `enable_project3_s3_data_events` | `true` | تسجيل عمليات ملفات المشروع 3 |
| `enable_integrated_ir_target` | `true` | سيرفر استجابة داخل المشروع 2 |
| `enable_guardduty` | `false` | تفعيل GuardDuty |
| `enable_guardduty_auto_response` | `false` | عزل تلقائي من تنبيهات GuardDuty |
| `enable_project3_encrypted_rds` | `false` | قاعدة RDS مشفرة (تحتاج `project3_db_password`) |
| `project5_github_repository` | فارغ | الـ repo المسموح له برفع الـ images |
| `project5_alert_email` | فارغ | بريد تنبيهات التطبيق |
| `project5_enable_containers` | `false` | تشغيل خدمة Fargate |
| `project5_image_tag` | `v1` | رقم الـ image المطلوب تشغيلها |
| `project5_enable_runtime_monitoring` | `false` | GuardDuty Runtime Monitoring |

باقي خيارات المشاريع 1 و2 و3 تتفعّل بإضافة المتغير داخل الـ `module` الخاص بها في `main.tf`.

## 10. النشر

**1. ملف `terraform.tfvars`** (لا يُرفع على Git):

```hcl
project5_github_repository = "owner/repo"
```

لو GitHub في حسابك يرسل أرقاماً في الهوية، فاكتبها بالصيغة `owner@OWNER_ID/repo@REPO_ID`.

**2. النشر:**

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

**3. متغيرات GitHub** (من `Settings` ← `Secrets and variables` ← `Actions`):

| المتغير | قيمته من `terraform output` |
|---|---|
| `AWS_ROLE_ARN` | `project5_github_role_arn` |
| `ECR_REPOSITORY_URL` | `project5_ecr_repository_url` |
| `API_URL` | `project5_api_url` |

**4. تشغيل الـ pipeline** بعمل `push` على `main`.

**5. الـ containers (اختياري):** ضع قيمة السر، ثم فعّل الخدمة برقم الـ commit الذي رفعه الـ pipeline:

```bash
aws secretsmanager put-secret-value --secret-id secure-app/service --secret-string "<value>"
```

```hcl
project5_enable_containers = true
project5_image_tag         = "<commit-sha>"
```

ثم `terraform apply`.

## 11. الاختبار

### أمن الـ API

```powershell
powershell -ExecutionPolicy Bypass -File .\project5\scripts\test_project5.ps1
```

| الاختبار | المتوقع |
|---|---|
| طلب بدون دخول | 401 |
| token مزيف | 401 |
| قراءة بمستخدم صحيح | 200 |
| إنشاء صحيح | 201 |
| حقل زائد | 400 |
| SQL injection | 403 |
| XSS | 403 |
| حذف بصلاحية `reader` | 403 |

النتيجة تُحفظ في `project5/docs/evidence/api_tests.txt`.

### عزل السيرفر
يقطع شبكة السيرفر المحدد، فاستخدم سيرفر المعمل فقط (`terraform output integrated_ir_target_instance_id`):

```bash
aws events put-events --region us-east-1 --entries '[{"Source":"depi.ir.containment","DetailType":"IsolateEC2","Detail":"{\"instance_id\":\"<instance-id>\"}"}]'
```

### التنبيه وتقرير الحادث
شغّل اختبار الـ API عدة مرات متتالية ليتجاوز عدد الطلبات المحظورة 5 خلال 5 دقائق، ثم ابحث عن التقرير في `reports/` داخل bucket الأدلة.

### الربط
اتبع [INTEGRATION_TEST_PLAN.md](INTEGRATION_TEST_PLAN.md).

## 12. حل المشاكل

| المشكلة | السبب | الحل |
|---|---|---|
| `Not authorized to perform sts:AssumeRoleWithWebIdentity` | اسم الـ repo لا يطابق الهوية المرسلة | راجع قيمة `sub` في CloudTrail وضعها في `project5_github_repository` |
| `a secret with this name is already scheduled for deletion` | حُذف السر خلال آخر 7 أيام | `aws secretsmanager restore-secret` ثم `terraform import` |
| `BucketNotEmpty` أثناء `destroy` | الـ bucket فيه ملفات أو versions | احفظ ما تحتاجه ثم احذف كل الـ versions |
| `InvalidPasswordException` | كلمة المرور لا تطابق السياسة | 14 حرفاً على الأقل بحروف كبيرة وصغيرة وأرقام ورموز |
| `EntityAlreadyExists` لمزود OIDC | المزود موجود في الحساب | أضف `create_github_oidc_provider = false` داخل `module "project5"` |

## 13. التكلفة والتنظيف

موارد مثل EC2 وWAF وKMS وAWS Config وBackup تُحاسب طوال تشغيلها. احفظ الأدلة والتقارير أولاً ثم:

```bash
terraform destroy
```

## 14. هيكل المستودع

```text
├── main.tf              # تجميع المشاريع
├── integration.tf       # صلاحيات الربط بين المشاريع
├── project5.tf          # ربط المشروع 5
├── variables.tf  outputs.tf  provider.tf  backend.tf  versions.tf  state_migrations.tf
├── modules/week1..week4 # المشروع 4
├── project1/  project2/  project3/   # week1..week4 و docs
├── project5/            # week1..week4 و docs و scripts
└── .github/workflows/secure-pipeline.yml
```

## 15. الحدود الحالية

- الخيارات المكتوب بجانبها "اختياري" غير منشورة بالإعداد الافتراضي.
- وحدة كشف التهديدات `modules/week2` معلّقة.
- جمع الأدلة لا يشمل RAM dump.
- ALB الخاص بالمشروع 4 للسجلات فقط، من غير listener.
- فحص Checkov لا يوقف الـ pipeline.
- المشروع معمل تعليمي، وليس إعداداً جاهزاً لبيئة إنتاج.
