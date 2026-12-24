output "kms_key_arn" {
  value = var.enable_kms ? aws_kms_key.data[0].arn : null
}
