# One command: creates a test user, signs in, runs the API security tests and saves the result.
# Run from anywhere:  powershell -ExecutionPolicy Bypass -File .\project5\scripts\test_project5.ps1
$root = Resolve-Path (Join-Path $PSScriptRoot "..\..")
Set-Location $root
$region = "us-east-1"
$email = "api-test@example.com"

function Stop-Test($message) { Write-Host "STOPPED: $message" -ForegroundColor Red; exit 1 }

Write-Host "1/4 Reading Terraform outputs..."
$pool = terraform output -raw project5_user_pool_id
if ($LASTEXITCODE -ne 0 -or -not $pool) { Stop-Test "Project 5 is not deployed. Run 'terraform apply' first." }
$client = terraform output -raw project5_user_pool_client_id
$api = terraform output -raw project5_api_url

Write-Host "2/4 Preparing the test user $email..."
$users = aws cognito-idp list-users --region $region --user-pool-id $pool --filter "email = \`"$email\`"" --query "length(Users)" --output text
if ($LASTEXITCODE -ne 0) { Stop-Test "Could not reach Cognito. Check your AWS credentials." }
if ($users -eq "0") {
    aws cognito-idp admin-create-user --region $region --user-pool-id $pool --username $email --message-action SUPPRESS --user-attributes "Name=email,Value=$email" "Name=email_verified,Value=true" | Out-Null
    if ($LASTEXITCODE -ne 0) { Stop-Test "Could not create the test user." }
}
# A new random password on every run; it is never printed or saved.
$password = "Aa1!" + [guid]::NewGuid().ToString("N")
aws cognito-idp admin-set-user-password --region $region --user-pool-id $pool --username $email --password $password --permanent
if ($LASTEXITCODE -ne 0) { Stop-Test "Could not set the password." }
aws cognito-idp admin-add-user-to-group --region $region --user-pool-id $pool --username $email --group-name reader
if ($LASTEXITCODE -ne 0) { Stop-Test "Could not add the user to the reader group." }

Write-Host "3/4 Signing in..."
$login = aws cognito-idp initiate-auth --region $region --client-id $client --auth-flow USER_PASSWORD_AUTH --auth-parameters "USERNAME=$email,PASSWORD=$password" | ConvertFrom-Json
$token = $login.AuthenticationResult.IdToken
if (-not $token) { Stop-Test "Sign-in failed." }

Write-Host "4/4 Running API security tests..."
$evidence = Join-Path $root "project5\docs\evidence"
New-Item -ItemType Directory -Force $evidence | Out-Null
$file = Join-Path $evidence "api_tests.txt"
& (Join-Path $root "project5\week2\tests\api_tests.ps1") -ApiUrl $api -Token $token | Tee-Object $file
Write-Host "Saved to $file"
