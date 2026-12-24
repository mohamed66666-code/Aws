output "acm_certificate_arn" {
  value = var.enable_acm_certificate ? aws_acm_certificate.application[0].arn : null
}
output "secret_arn" {
  value = var.enable_secret ? aws_secretsmanager_secret.application[0].arn : null
}
