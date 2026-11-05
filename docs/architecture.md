# Architecture

```
┌─────────────────────────────────────────────────┐
│                      AWS                         │
│  ┌───────────────────────────────────────────┐  │
│  │  VPC (10.x.0.0/16)                        │  │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐ │  │
│  │  │ public   │  │ public   │  │ public   │ │  │
│  │  │ subnet   │  │ subnet   │  │ subnet   │ │  │
│  │  │ (no auto │  │ (no auto │  │ (no auto │ │  │
│  │  │  pub IP) │  │  pub IP) │  │  pub IP) │ │  │
│  │  └──────────┘  └──────────┘  └──────────┘ │  │
│  │  ┌─────────────────────────────────────┐  │  │
│  │  │ Security Group: 443 in (allowlist)  │  │  │
│  │  │ HTTPS + DNS out only                │  │  │
│  │  └─────────────────────────────────────┘  │  │
│  │  VPC Flow Logs → CloudWatch (90-365d)     │  │
│  └───────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
```

## Design decisions

| Decision | Reason |
|---|---|
| No `0.0.0.0/0` on ingress | Attack surface reduced to known CIDRs |
| No auto-assign public IPs | Instances never accidentally public |
| Egress limited to 443 + 53 | Data exfiltration via odd ports blocked |
| Flow logs with retention | Audit trail for forensics & compliance |
| Modules per concern | Reused across dev/prod with different inputs |
| S3 backend + DynamoDB lock | Team-safe state; `encrypt = true` at rest |
