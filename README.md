# Terraform AWS Secure Infrastructure

![Terraform](https://github.com/yonchrist237/terraform-aws-secure-infra/actions/workflows/terraform.yml/badge.svg)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

Modular, multi-environment Infrastructure-as-Code for a **secure-by-default AWS landing zone**. Every security decision is documented in [docs/architecture.md](docs/architecture.md).

## 🔐 Security Controls

- **Least-privilege networking** — ingress on 443 from allowlisted CIDRs only; egress restricted to HTTPS + DNS
- **VPC Flow Logs** → CloudWatch with 90-day (dev) / 365-day (prod) retention
- **No public IPs by default** — `map_public_ip_on_launch = false`
- **Enforced tagging** — provider-level `default_tags`
- **tfsec in CI** — every PR scanned for misconfigurations before merge
- **Encrypted remote state** — S3 backend with DynamoDB locking (see `environments/dev/main.tf`)

## 📁 Structure

```
├── modules/
│   ├── vpc/                 # VPC, subnets, flow logs
│   └── security-group/      # Least-privilege SG
├── environments/
│   ├── dev/                 # 2 AZs, 90d log retention
│   └── prod/                # 3 AZs, 365d log retention
├── docs/architecture.md
└── .github/workflows/       # fmt, validate, tfsec
```

## 🚀 Usage

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

Configure the S3 backend first (uncomment the `backend "s3"` block and create the bucket + lock table).

## ⚙️ CI Checks

Every PR runs: `terraform fmt -check`, `terraform validate`, and `tfsec` (fails on any finding).

---

**Author:** Christian Tibeng · [MIT License](LICENSE)
