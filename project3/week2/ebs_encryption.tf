resource "aws_ebs_volume" "encrypted_lab" {
  count             = var.enable_encrypted_ebs ? 1 : 0
  availability_zone = data.aws_availability_zones.available.names[0]
  size              = 1
  encrypted         = true
  kms_key_id        = var.enable_kms ? aws_kms_key.data[0].arn : null
  tags              = merge(var.common_tags, { Name = "project3-encrypted-ebs-lab" })
}

data "aws_availability_zones" "available" {
  state = "available"
}
