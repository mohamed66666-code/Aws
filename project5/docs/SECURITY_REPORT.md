# Application security report
Fill the Result columns from your own runs (`scripts/collect_evidence.ps1` and the pipeline artifacts).

## Pipeline scans
| Scan | Tool | Result | Evidence file |
|---|---|---|---|
| Secrets | gitleaks | | |
| SAST | Semgrep | | |
| IaC | Checkov | | |
| SCA | pip-audit | | |
| Image | ECR scan | | |
| DAST | OWASP ZAP | | |

## API tests
| Case | Expected | Result |
|---|---|---|
| No token / forged token | 401 | |
| Valid list / create | 200 / 201 | |
| Extra field | 400 | |
| SQL injection / XSS | 403 | |
| Reader deletes | 403 | |

## Findings and fixes
| Finding | Severity | Fix | Status |
|---|---|---|---|
| | | | |

## Residual risks
- Password auth flow is enabled for lab testing; disable it outside the lab.
- Single region; no cross-region recovery.
