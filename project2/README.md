# المشروع 2: أمن الشبكات والاتصال الهجين

شبكة متعددة الطبقات، وربطها بشبكات أخرى، وحماية أطرافها ومراقبتها.

**دليل الحالة:** ✅ منشور واتأكدنا إنه شغال · 🟢 منشور ولسه ما اتجربش وظيفياً · ⚪ موجود في الكود ومقفول (ما اتجربش) · 📄 توثيق وتصميم فقط

## اللي بيعمله

| الأسبوع | المكوّن | الحالة | يتفعّل بـ |
|---|---|---|---|
| 1 | VPC `10.60.0.0/16` بـ public وprivate subnets | 🟢 | |
| 1 | NACLs وSecurity Group للتطبيق، ودور EC2 مع SSM | 🟢 | |
| 1 | NAT Gateway | ⚪ | `enable_nat_gateway` |
| 1 | EC2 / Bastion | ⚪ | `enable_ec2`، `enable_bastion` |
| 1 | ALB | ⚪ | `enable_alb` |
| 1 | RDS | ⚪ | `enable_rds`، `db_password` |
| 2 | VPC Peering | ✅ في المشروع الكامل · ⚪ لوحده | `enable_vpc_peering`، `peer_vpc_id`، `peer_vpc_cidr` |
| 2 | S3 Gateway endpoint | 🟢 في المشروع الكامل · ⚪ لوحده | `enable_s3_endpoint` |
| 2 | Interface endpoints | ⚪ | `enable_interface_endpoints` |
| 2 | Transit Gateway | ⚪ | `enable_transit_gateway` |
| 2 | Site-to-Site VPN | ⚪ | `enable_site_to_site_vpn`، `customer_gateway_ip`، `on_premises_cidr` |
| 2 | Client VPN | ⚪ | `enable_client_vpn`، `server_certificate_arn` |
| 3 | S3 origin خاص ومشفر، وCloudFront OAC | 🟢 | |
| 3 | CloudFront | ⚪ | `enable_cloudfront` |
| 3 | WAF | ⚪ | `enable_waf` |
| 3 | Shield Advanced (اشتراك مكلف جداً) | ⚪ | `enable_shield_advanced` |
| 3 | Route 53 record | ⚪ | `enable_route53_record` مع الـ zone والاسم وCloudFront |
| 4 | Athena workgroup وlog group وtraffic mirror filter | 🟢 | |
| 4 | VPC Flow Logs خاصة بالمشروع | ⚪ | `enable_flow_logs` |
| 4 | Traffic Mirroring session | ⚪ | `enable_traffic_mirroring` مع ENI مصدر وtarget |
| - | Direct Connect وGlobal Accelerator | 📄 | |

## الربط مع باقي المشاريع
- Peering مع المشروع 1.
- دور EC2 يقرأ ويكتب في bucket المشروع 3.
- الـ private subnets تستقبل RDS المشروع 3 (اختياري).
- سيرفر الاستجابة التجريبي للمشروع 4 وحاويات المشروع 5 تعمل داخل هذه الشبكة.

## المخرجات
`vpc_id`، `vpc_cidr`، `public_subnet_ids`، `private_subnet_ids`، `application_security_group_id`، `ec2_role_name`، `vpc_peering_connection_id`، `alb_dns_name`، `cloudfront_domain_name`، `flow_log_id`.

## طريقة التشغيل

### أ) ضمن المشروع الكامل (الطريقة المعتمدة)
من الفولدر الرئيسي:

```bash
terraform init
terraform plan
terraform apply
```

لتفعيل خيار مقفول، أضفه داخل `module "project2"` في `main.tf` (ملف `terraform.tfvars` الرئيسي لا يصل لمتغيرات المشروع مباشرة).

### ب) المشروع لوحده
انسخ فولدر `project2` لمكان **خارج** المستودع، وافتح PowerShell داخل النسخة:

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

- الإعداد الافتراضي ينشئ **30 resource** (حسب `terraform plan` بتاريخ 2026-12-24). التشغيل المنفرد اتجرب بـ `plan` فقط، وليس `apply`.
- الـ state هنا محلي داخل النسخة، فلا تمسحها قبل `destroy`.
- **لا تشغّله لوحده والمشروع الكامل منشور في نفس الحساب**، لأن أسماء الموارد ستتعارض.

## المستندات
في [docs](docs): معمارية الشبكة، الاتصال الهجين، أمن الأطراف، المراقبة والاستجابة.
