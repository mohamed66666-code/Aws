# AWS Secure Cloud Platform — مشروع التخرج (Digital Egypt Pioneers)

خمسة مشاريع أمنية على AWS، مبنية بـ **Terraform** ومربوطة ببعضها في نشر واحد (حساب واحد، region `us-east-1`، وstate واحد).

## 1. المشاريع

| # | المشروع | المحتوى المنشور بالإعداد الافتراضي | الفولدر |
|---|---|---|---|
| 1 | الحوكمة والشبكة الأساسية | VPC بأربع subnets، NACLs وSecurity Group، IAM roles وpassword policy، Access Analyzer، Budget | `project1/` |
| 2 | أمن الشبكات | VPC ثانية، VPC Peering مع المشروع 1، S3 endpoint، NACLs، Athena workgroup | `project2/` |
| 3 | حماية البيانات | S3 bucket للبيانات: تشفير، versioning، lifecycle، منع الوصول العام | `project3/` |
| 4 | كشف التهديدات والاستجابة للحوادث | CloudTrail، Config، Flow Logs، Athena، أدلة جنائية، عزل EC2، تقرير الحادث | `modules/` |
| 5 | أمن التطبيقات وDevSecOps | API محمي، pipeline أمني، ECR وECS، backup، conformance pack، dashboard | `project5/` |

الموارد الاختيارية في فولدرات `project1` و`project2` و`project3` تتفعّل من متغيرات كل مشروع، ومعظمها مقفول لتقليل التكلفة. وحدة `modules/week2` (خدمات كشف التهديدات) موجودة لكن استدعاءها معلّق في `main.tf`.

## 2. المعمارية

```mermaid
flowchart LR
  GH[GitHub Actions] -->|OIDC| ECR
  User((User)) --> WAF --> API[API Gateway + Cognito]
  subgraph P5[Project 5]
    ECR[ECR / ECS]
    API --> L[Lambda] --> DB[(DynamoDB)]
  end
  subgraph NET[Projects 1 + 2]
    V1[VPC 10.40.0.0/16] <-->|Peering| V2[VPC 10.60.0.0/16]
  end
  L --> D[(Project 3 data bucket)]
  subgraph P4[Project 4]
    T[CloudTrail + Flow Logs] --> S[(Central logs)]
    IR[Isolation Lambda] --> R[Report Lambda] --> E[(Evidence bucket)]
  end
  NET --> T
  D -. object events .-> T
  WAF -. alarm .-> R
```

## 3. الربط بين المشاريع

| من | إلى | الربط |
|---|---|---|
| 1 | 2 | VPC Peering، مع السماح للشبكة المقابلة في NACLs وSecurity Groups |
| 2 | 3 | دور EC2 في المشروع 2 يقرأ ويكتب في bucket البيانات |
| 1، 2 | 4 | VPC Flow Logs تروح للسجلات المركزية |
| 3 | 4 | CloudTrail يسجل عمليات الملفات في bucket البيانات |
| 1 | 4 | دور المراجعة (audit) يقرأ السجلات المركزية |
| 4 | 2 | سيرفر تجريبي للاستجابة داخل شبكة المشروع 2، ومجموعة عزل في نفس الـ VPC |
| 5 | 2 | خدمة ECS تعمل داخل شبكة المشروع 2 (عند تفعيل الـ containers) |
| 5 | 3 | الـ API يصدّر البيانات إلى bucket المشروع 3 |
| 5 | 4 | إنذار الـ WAF يشغّل Lambda تقرير الحادث، والـ conformance pack يعتمد على AWS Config |

التفاصيل في [INTEGRATION_ARCHITECTURE.md](INTEGRATION_ARCHITECTURE.md)، وخطوات اختبار الربط في [INTEGRATION_TEST_PLAN.md](INTEGRATION_TEST_PLAN.md).

## 4. الاستجابة للحوادث (المشروع 4)

**LOG → ANALYZE → INVESTIGATE → CONTAIN → PRESERVE → REPORT**

- **العزل:** حدث `IsolateEC2` (المصدر `depi.ir.containment`) يشغّل Lambda تطلب جمع معلومات النظام عبر SSM، ثم تنقل السيرفر إلى مجموعة عزل بلا أي قواعد دخول أو خروج.
- **التقرير:** حدث `ContainmentCompleted` يشغّل Lambda تحفظ تقرير Markdown في bucket الأدلة.
- **العزل اليدوي:** `modules/week3/containment_forensics.sh` يأخذ EBS snapshots، ويعزل السيرفر، ويمكنه تعطيل Access Key.
- **الحدود:** جمع المعلومات لا يشمل RAM dump. الربط التلقائي مع GuardDuty متاح عبر `enable_guardduty_auto_response` ومقفول افتراضياً.

## 5. أمن التطبيقات (المشروع 5)

- **الـ API:** ‏Cognito بمجموعتي `admin` و`reader`، صلاحيات حسب الدور وصاحب البيانات، تحقق من المدخلات، WAF، وthrottling.
- **الـ pipeline:** ‏gitleaks وCheckov (تنبيه فقط) وSemgrep وpip-audit، ثم بناء الـ image وتوقيعها بـ cosign، ثم فحص ZAP. الدخول على AWS عبر OIDC من غير مفاتيح محفوظة.
- **الاستمرارية:** ‏AWS Backup وconformance pack وdashboard وتنبيهات SNS.

التفاصيل والمستندات في [project5/README.md](project5/README.md) و`project5/docs/`.

## 6. المتطلبات والنشر

Terraform وAWS CLI وبيانات دخول AWS بالصلاحيات اللازمة. الـ backend في `backend.tf` يشير إلى S3 bucket موجود مسبقاً، فغيّره لو هتنشر على حساب آخر.

ملف `terraform.tfvars` (لا يُرفع على Git):

```hcl
project5_github_repository = "owner@OWNER_ID/repo@REPO_ID"
```

الصيغة لازم تطابق الـ `sub` الذي يرسله GitHub. في بعض الحسابات يكون `owner/repo` فقط، ولو فشل الدخول تظهر القيمة الفعلية في CloudTrail ضمن حدث `AssumeRoleWithWebIdentity`.

```bash
terraform init
terraform plan
terraform apply
```

متغيرات الـ repository في GitHub، وقيمها من `terraform output`:

| المتغير | الـ output |
|---|---|
| `AWS_ROLE_ARN` | `project5_github_role_arn` |
| `ECR_REPOSITORY_URL` | `project5_ecr_repository_url` |
| `API_URL` | `project5_api_url` |

## 7. الاختبار

اختبارات أمان الـ API (تنشئ مستخدم `reader` تجريبي):

```powershell
powershell -ExecutionPolicy Bypass -File .\project5\scripts\test_project5.ps1
```

تغطي: الطلب بدون دخول، token مزيف، القراءة والإنشاء، حقل زائد، SQL injection، XSS، ومنع الحذف على `reader`.

اختبار العزل (يقطع شبكة السيرفر المحدد، فاستخدم سيرفر المعمل فقط):

```bash
aws events put-events --region us-east-1 --entries '[{"Source":"depi.ir.containment","DetailType":"IsolateEC2","Detail":"{\"instance_id\":\"<instance-id>\"}"}]'
```

## 8. التكلفة والتنظيف

بعض الموارد تُحاسب طوال تشغيلها (EC2 وWAF وKMS وAWS Config وغيرها). احفظ الأدلة والتقارير أولاً ثم:

```bash
terraform destroy
```

لو توقف الحذف على S3 bucket غير فارغ، احذف كل الـ object versions منه بعد التأكد أنك لا تحتاجها. ولو أعدت النشر خلال 7 أيام ووجدت الـ secret مجدولاً للحذف، استرجعه بـ `restore-secret` ثم `terraform import`.

## 9. هيكل المستودع

```text
├── main.tf, integration.tf, project5.tf   # تجميع المشاريع والربط بينها
├── variables.tf, outputs.tf, provider.tf, backend.tf, versions.tf, state_migrations.tf
├── modules/week1..week4                   # المشروع 4
├── project1/  project2/  project3/        # كل مشروع: week1..week4 و docs
├── project5/                              # week1..week4 و docs و scripts
└── .github/workflows/secure-pipeline.yml
```

---

## 👥 رابعاً: أعضاء الفريق ومسؤوليات كل عضو

تم توزيع العمل بنظام **الملكية المستمرة للمجال التقني** مع **قيادة أسبوعية** لضمان التكامل التام بين جميع أجزاء المشروع:

### 1. مروان سعداوي — مهندس معمارية الأمان ومسؤول الـ Logging *(قائد الأسبوع 1)*
* **ماذا عمل:** صمّم البنية التحتية لتسجيل الأحداث وحمايتها (`Central Log Bucket` و `KMS`)، وفعّل معايير الامتثال في `Security Hub`، ونفّذ سيناريو احتواء `Public S3 Bucket`، وصمّم معمارية الأتمتة `SOAR` وكتب الملخص التنفيذي.
* **التقنيات المستخدمة:** `AWS Organizations`, `CloudTrail`, `S3`, `KMS`, `IAM`, `Security Hub`, `Trusted Advisor`, `Terraform`, `draw.io`.
* **الهدف من شغله:** ضمان وجود مصدر سجلات مركزي آمن ومشفّر غير قابل للتلاعب، وتوحيد لوحة الامتثال الأمني.
* **من يستفيد من شغله:** **أميرة السيد وأحمد شوقي** (لتحليل السجلات وبناء التنبيهات)، **محمد الخباطي** (لمراجعة النتائج)، والإدارة غير التقنية (من خلال الـ `Executive Summary`).

### 2. أميرة السيد — مهندس مصادر اللوجات والتحليل *(Log Sources & Analytics Engineer)*
* **ماذا عملت:** فعّلت سجلات الشبكة والوصول وموازن الأحمال (`VPC Flow`, `S3 Access`, `ALB Logs`)، وبنت بيئة استعلام سريعة عبر `Athena`، وشغّلت `Inspector` و `Macie` لاكتشاف الثغرات والبيانات الحساسة، وجمعت الأدلة وبنت الخط الزمني (`Timeline`) وحسبت مؤشرات `MTTD/MTTR`.
* **التقنيات المستخدمة:** `VPC Flow Logs`, `S3 Access Logs`, `ALB/ELB Logs`, `Amazon Athena`, `AWS Glue`, `SQL`, `Amazon Inspector`, `Amazon Macie`, `Terraform`.
* **الهدف من شغلها:** تحويل السجلات الخام إلى إجابات تحقيق دقيقة (من؟ ومتى؟ ومن أين؟ وماذا فعل؟) وقياس كفاءة سرعة الاكتشاف والاستجابة.
* **من يستفيد من شغلها:** **أحمد شوقي** (لتطوير قواعد الاكتشاف)، **محمد الخباطي** (لبناء تحليل السبب الجذري `RCA`)، و**نوران طارق** (لتوثيق الأدلة ومقارنة الأداء قبل وبعد الأتمتة).

### 3. أحمد شوقي — مهندس الاكتشاف والمراقبة *(قائد الأسبوع 2)*
* **ماذا عمل:** ربط السجلات بـ `CloudWatch` و `AWS Config`، وفعّل منظومة الاكتشاف الذكي (`GuardDuty` و `Detective`) وقواعد الامتثال، ونفّذ سيناريو احتواء المفاتيح المسربة (`Exposed Access Keys`)، وبنى أتمتة الرد الفوري عليها.
* **التقنيات المستخدمة:** `CloudWatch (Logs, Metric Filters, Alarms)`, `AWS Config`, `GuardDuty`, `Detective`, `SNS`, `EventBridge`, `Lambda (Python)`, `Terraform`.
* **الهدف من شغله:** تحويل السجلات الصامتة إلى تنبيهات استباقية فورية وتقليص زمن احتواء تسريب بيانات الاعتماد إلى ثوانٍ.
* **من يستفيد من شغله:** **محمد الخباطي ومروان سعداوي** (لفرز التنبيهات وربطها بـ `MITRE ATT&CK`)، و**نوران طارق** (لدمج أتمتة المفاتيح في منظومة الـ `SOAR` والعرض العملي).

### 4. محمد الخباطي — قائد الاستجابة والتحقيق الجنائي *(قائد الأسبوع 3)*
* **ماذا عمل:** وضع منهجية الاستجابة المعتمدة (`NIST SP 800-61`) وقوالب العمل، وفرز التنبيهات وربطها بمصفوفة `MITRE ATT&CK`، وقاد سيناريو اختراق خادم `EC2` والتحقيق الجنائي، وكتب تحليل السبب الجذري (`RCA`) والتقرير التقني النهائي والدروس المستفادة.
* **التقنيات المستخدمة:** `NIST SP 800-61`, `MITRE ATT&CK`, `EC2 / EBS Snapshots`, `Security Groups & NACLs`, `Detective`, `Volatility`, `The Sleuth Kit`, `Athena`.
* **الهدف من شغله:** احتواء الاختراقات وفق تسلسل جنائي يحمي الأدلة الرقمية من التلف، وفهم الجذور الحقيقية للحوادث لمنع تكرارها.
* **من يستفيد من شغله:** **جميع أعضاء الفريق** (للالتزام بالمنهجية والـ Playbooks)، **نوران طارق** (لتحويل خطوات الاحتواء اليدوية إلى أتمتة)، والجهات الفنية والإدارية (من خلال التقرير التقني والـ `RCA`).

### 5. نوران طارق — مهندس الأتمتة ومنسق المشروع *(قائد الأسبوع 4)*
* **ماذا عملت:** أسست البنية التحتية المشتركة (`IaC`) والصلاحيات وقوالب التوثيق، وجمّعت `Detection Baseline`، وأدارت مخزن الأدلة وتوثيق سلسلة الحيازة (`Chain of Custody`)، وبنت سكربتات الاحتواء (`containment_forensics.sh`) وتحسينات جمع بيانات الذاكرة وتوليد التقارير عبر `SSM`، وطوّرت منظومة الأتمتة (`SOAR` و `lambda_remediation.py`) وقادت العرض العملي (`Demo`) والتجميع النهائي.
* **التقنيات المستخدمة:** `Terraform`, `Python (boto3)`, `AWS Lambda`, `EventBridge`, `SSM (Run Command & Automation)`, `Step Functions`, `Bash`, `Git`.
* **الهدف من شغلها:** توحيد بيئة العمل، ضمان سلامة الأدلة رقمياً، أتمتة الاستجابة للحوادث بالكامل، وإخراج المشروع كمنتج متكامل وجاهز للعرض.
* **من يستفيد من شغلها:** **جميع أعضاء الفريق** (بدءاً من البنية المشتركة وحتى العرض النهائي)، **محمد الخباطي وأميرة السيد** (من خلال سكربتات جمع الأدلة والتقارير الآلية)، ولجنة التقييم والجهات المستفيدة.
