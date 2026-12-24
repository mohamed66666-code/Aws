# Target AWS account / OU structure

```text
AWS Organization (management / payer account)
├── Security OU
│   ├── Log Archive account (central immutable log storage)
│   └── Audit account (security tooling / delegated administration)
└── Workloads OU
    ├── Development account
    ├── Test account
    └── Production account
```

The PDF asks for Organizations, OUs, member accounts and consolidated billing. This is the recommended lab structure, not a statement that these accounts exist. For the current personal Free Tier account, Organizations may be unavailable or unsuitable; keep the Terraform feature disabled. The management account should not host ordinary workloads. Use distinct, monitored email inboxes for each member account. Consolidated billing is configured through Organizations and Billing preferences.
