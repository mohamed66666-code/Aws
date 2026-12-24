output "api_url" { value = aws_api_gateway_stage.prod.invoke_url }
output "api_name" { value = aws_api_gateway_rest_api.this.name }
output "user_pool_id" { value = aws_cognito_user_pool.this.id }
output "user_pool_client_id" { value = aws_cognito_user_pool_client.this.id }
output "table_arn" { value = aws_dynamodb_table.notes.arn }
output "lambda_name" { value = aws_lambda_function.api.function_name }
output "web_acl_name" { value = aws_wafv2_web_acl.api.name }
