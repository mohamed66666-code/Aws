output "macie_account_status" {
  value = var.enable_macie ? aws_macie2_account.this[0].status : "DISABLED"
}
