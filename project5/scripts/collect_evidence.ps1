# Saves real results from your account into project5/docs/evidence (read-only AWS calls).
param([Parameter(Mandatory)][string]$ApiUrl, [Parameter(Mandatory)][string]$Token, [string]$ImageTag)

$out = Join-Path $PSScriptRoot "..\docs\evidence"
New-Item -ItemType Directory -Force $out | Out-Null

& (Join-Path $PSScriptRoot "..\week2\tests\api_tests.ps1") -ApiUrl $ApiUrl -Token $Token |
    Tee-Object (Join-Path $out "api_tests.txt")
aws backup list-backup-jobs --by-resource-type DynamoDB | Out-File (Join-Path $out "backup_jobs.json") -Encoding utf8
aws configservice describe-conformance-pack-compliance --conformance-pack-name secure-app-baseline |
    Out-File (Join-Path $out "conformance.json") -Encoding utf8
if ($ImageTag) {
    aws ecr describe-image-scan-findings --repository-name secure-app-service --image-id imageTag=$ImageTag |
        Out-File (Join-Path $out "ecr_scan.json") -Encoding utf8
}
