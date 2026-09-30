terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "secure-infra"
      Environment = "prod"
      ManagedBy   = "terraform"
      Owner       = "christian-tibeng"
    }
  }
}

module "vpc" {
  source                  = "../../modules/vpc"
  name_prefix             = "secure-infra-prod"
  cidr_block              = "10.20.0.0/16"
  availability_zones      = ["us-east-1a", "us-east-1b", "us-east-1c"]
  flow_log_retention_days = 365   # longer audit retention in prod
}

module "app_sg" {
  source      = "../../modules/security-group"
  name_prefix = "secure-infra-prod"
  vpc_id      = module.vpc.vpc_id
  # prod uses tight /32 office IPs only — never 0.0.0.0/0 on 443
  allowed_ingress_cidrs = var.allowed_ingress_cidrs
}

variable "allowed_ingress_cidrs" {
  type = list(string)
}
