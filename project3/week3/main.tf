resource "aws_secretsmanager_secret" "application" {
  count                   = var.enable_secret ? 1 : 0
  name                    = "${var.project_name}/${var.environment}/application"
  description             = var.secret_description
  recovery_window_in_days = 7
  tags                    = var.common_tags
}

resource "aws_ssm_parameter" "secure_application" {
  count       = var.enable_secure_parameter ? 1 : 0
  name        = "/${var.project_name}/${var.environment}/application/secure-value"
  description = "Secure application parameter"
  type        = "SecureString"
  value       = var.secure_parameter_value
  tags        = var.common_tags

  lifecycle {
    precondition {
      condition     = var.secure_parameter_value != null
      error_message = "Set secure_parameter_value before enabling the SecureString parameter."
    }
  }
}
