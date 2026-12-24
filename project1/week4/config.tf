resource "aws_config_config_rule" "root_mfa" {

  count = var.enable_config_rules ? 1 : 0
  name  = "root-account-mfa-enabled"
  source {

    owner             = "AWS"
    source_identifier = "ROOT_ACCOUNT_MFA_ENABLED"
  }

}

resource "aws_config_config_rule" "s3_public_read" {

  count = var.enable_config_rules ? 1 : 0
  name  = "s3-bucket-public-read-prohibited"
  source {

    owner             = "AWS"
    source_identifier = "S3_BUCKET_PUBLIC_READ_PROHIBITED"
  }

}

resource "aws_config_config_rule" "encrypted_volumes" {

  count = var.enable_config_rules ? 1 : 0
  name  = "encrypted-volumes"
  source {

    owner             = "AWS"
    source_identifier = "ENCRYPTED_VOLUMES"
  }

}

resource "aws_config_config_rule" "s3_encryption" {

  count = var.enable_config_rules ? 1 : 0
  name  = "s3-bucket-server-side-encryption-enabled"
  source {

    owner             = "AWS"
    source_identifier = "S3_BUCKET_SERVER_SIDE_ENCRYPTION_ENABLED"
  }

}
