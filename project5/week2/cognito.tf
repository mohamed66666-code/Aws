resource "random_id" "suffix" {
  byte_length = 3
}

resource "aws_cognito_user_pool" "this" {
  name                     = "${var.name}-users"
  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]
  mfa_configuration        = "OPTIONAL"

  software_token_mfa_configuration {
    enabled = true
  }

  password_policy {
    minimum_length    = 14
    require_lowercase = true
    require_uppercase = true
    require_numbers   = true
    require_symbols   = true
  }

  admin_create_user_config {
    allow_admin_create_user_only = true
  }
}

resource "aws_cognito_user_pool_domain" "this" {
  domain       = "${var.name}-${random_id.suffix.hex}"
  user_pool_id = aws_cognito_user_pool.this.id
}

# OAuth 2.0 / OIDC authorization code flow (public client, PKCE); password flow is for lab tests.
resource "aws_cognito_user_pool_client" "this" {
  name                                 = "${var.name}-client"
  user_pool_id                         = aws_cognito_user_pool.this.id
  generate_secret                      = false
  explicit_auth_flows                  = ["ALLOW_USER_PASSWORD_AUTH", "ALLOW_USER_SRP_AUTH", "ALLOW_REFRESH_TOKEN_AUTH"]
  allowed_oauth_flows_user_pool_client = true
  allowed_oauth_flows                  = ["code"]
  allowed_oauth_scopes                 = ["openid", "email", "profile"]
  supported_identity_providers         = ["COGNITO"]
  callback_urls                        = ["http://localhost:3000/callback"]
  prevent_user_existence_errors        = "ENABLED"
}

# RBAC groups
resource "aws_cognito_user_group" "this" {
  for_each     = toset(["admin", "reader"])
  name         = each.key
  user_pool_id = aws_cognito_user_pool.this.id
}
