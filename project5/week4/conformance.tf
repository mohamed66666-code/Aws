resource "aws_config_conformance_pack" "this" {
  count = var.enable_conformance_pack ? 1 : 0
  name  = "${var.name}-baseline"

  lifecycle {
    precondition {
      condition     = var.config_recorder_name != ""
      error_message = "The AWS Config recorder from Project 4 is required."
    }
  }

  template_body = yamlencode({
    Resources = {
      for key, rule in {
        DynamoPitr    = "DYNAMODB_PITR_ENABLED"
        LambdaPublic  = "LAMBDA_FUNCTION_PUBLIC_ACCESS_PROHIBITED"
        ApiGwLogging  = "API_GW_EXECUTION_LOGGING_ENABLED"
        S3Tls         = "S3_BUCKET_SSL_REQUESTS_ONLY"
        CloudTrailOn  = "CLOUD_TRAIL_ENABLED"
        RdsEncrypted  = "RDS_STORAGE_ENCRYPTED"
        EbsEncrypted  = "ENCRYPTED_VOLUMES"
        EcrScanOnPush = "ECR_PRIVATE_IMAGE_SCANNING_ENABLED"
        } : key => {
        Type = "AWS::Config::ConfigRule"
        Properties = {
          ConfigRuleName = "${var.name}-${lower(key)}"
          Source         = { Owner = "AWS", SourceIdentifier = rule }
        }
      }
    }
  })
}
