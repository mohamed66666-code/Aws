# Let Project 1's existing audit role read Project 4 central monitoring logs.
# This intentionally does not grant read access to Project 3's application data.
resource "aws_iam_role_policy" "project1_audit_read_project4_logs" {
  name = "project1-audit-read-project4-central-logs"
  role = reverse(split("/", module.project1.audit_role_arn))[0]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListCentralAuditBucket"
        Effect   = "Allow"
        Action   = ["s3:GetBucketLocation", "s3:ListBucket"]
        Resource = module.week1_logging.central_logs_bucket_arn
      },
      {
        Sid      = "ReadCentralAuditLogObjects"
        Effect   = "Allow"
        Action   = ["s3:GetObject"]
        Resource = "${module.week1_logging.central_logs_bucket_arn}/*"
      },
      {
        Sid      = "DecryptCentralAuditLogs"
        Effect   = "Allow"
        Action   = ["kms:Decrypt", "kms:DescribeKey"]
        Resource = module.week1_logging.cloudtrail_kms_key_arn
      }
    ]
  })
}

# Project 2 application tier reads and writes Project 3's data bucket.
resource "aws_iam_role_policy" "project2_app_access_project3_data" {
  name = "project2-app-access-project3-data"
  role = module.project2.ec2_role_name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListDataBucket"
        Effect   = "Allow"
        Action   = ["s3:GetBucketLocation", "s3:ListBucket"]
        Resource = module.project3.data_bucket_arn
      },
      {
        Sid      = "ReadWriteDataObjects"
        Effect   = "Allow"
        Action   = ["s3:GetObject", "s3:PutObject"]
        Resource = "${module.project3.data_bucket_arn}/*"
      }
    ]
  })
}
