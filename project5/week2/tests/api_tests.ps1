# API security tests. $Token = Cognito IdToken of a user in the "reader" group.
param([Parameter(Mandatory)][string]$ApiUrl, [Parameter(Mandatory)][string]$Token)

function Invoke-Case($Name, $Expected, $Method, $Path, $Body, $Auth) {
    $headers = @{}
    if ($Auth) { $headers.Authorization = $Auth }
    $request = @{ Uri = "$ApiUrl$Path"; Method = $Method; Headers = $headers; UseBasicParsing = $true; ContentType = "application/json" }
    if ($Body) { $request.Body = $Body }
    try { $code = [int](Invoke-WebRequest @request).StatusCode }
    catch { $code = [int]$_.Exception.Response.StatusCode }
    $result = if ($code -eq $Expected) { "PASS" } else { "FAIL" }
    "{0}  {1}: expected {2}, got {3}" -f $result, $Name, $Expected, $code
}

Invoke-Case "No token"                401 GET    "/notes"   $null                    $null
Invoke-Case "Forged token"            401 GET    "/notes"   $null                    "abc.def.ghi"
Invoke-Case "Valid list"              200 GET    "/notes"   $null                    $Token
Invoke-Case "Valid create"            201 POST   "/notes"   '{"text":"hello"}'       $Token
Invoke-Case "Extra field"             400 POST   "/notes"   '{"text":"a","role":"admin"}' $Token
Invoke-Case "SQL injection (WAF)"     403 POST   "/notes"   '{"text":"1 UNION SELECT password FROM users--"}' $Token
Invoke-Case "XSS (WAF)"               403 POST   "/notes"   '{"text":"<script>alert(1)</script>"}' $Token
Invoke-Case "Reader cannot delete"    403 DELETE "/notes/1" $null                    $Token
