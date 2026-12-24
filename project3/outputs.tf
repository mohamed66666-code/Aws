output "data_bucket_name" {
  description = "Name of the Project 3 secure data bucket"
  value       = module.week1.bucket_name
}

output "data_bucket_arn" {
  description = "ARN of the Project 3 secure data bucket"
  value       = module.week1.bucket_arn
}

output "kms_key_arn" {
  description = "KMS key ARN when KMS is enabled"
  value       = module.week2.kms_key_arn
}

output "acm_certificate_arn" {
  description = "ACM certificate ARN when certificate deployment is enabled"
  value       = module.week3.acm_certificate_arn
}
