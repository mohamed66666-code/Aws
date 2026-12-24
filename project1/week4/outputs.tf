output "config_rule_names" {
  value = concat(aws_config_config_rule.root_mfa[*].name, aws_config_config_rule.s3_public_read[*].name, aws_config_config_rule.encrypted_volumes[*].name, aws_config_config_rule.s3_encryption[*].name)
}

output "guardduty_detector_id" {
  value = try(aws_guardduty_detector.this[0].id, null)
}

output "security_hub_arn" {
  value = try(aws_securityhub_account.this[0].arn, null)
}
