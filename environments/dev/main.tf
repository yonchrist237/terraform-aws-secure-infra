terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    # Configure per environment — state locking keeps teams safe
    # bucket         = "yonchrist237-terraform-state"
    # key            = "secure-infra/dev/terraform.tfstate"
    # region         = "us-east-1"
    # dynamodb_table = "terraform-locks"
    # encrypt        = true
  }

  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "secure-infra"
      Environment = "dev"
      ManagedBy   = "terraform"
      Owner       = "christian-tibeng"
    }
  }
}

module "vpc" {
  source             = "../../modules/vpc"
  name_prefix        = "secure-infra-dev"
  cidr_block         = "10.10.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b"]
}

module "app_sg" {
  source                = "../../modules/security-group"
  name_prefix           = "secure-infra-dev"
  vpc_id                = module.vpc.vpc_id
  allowed_ingress_cidrs = var.allowed_ingress_cidrs
}
