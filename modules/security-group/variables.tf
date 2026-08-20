variable "name_prefix" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "allowed_ingress_cidrs" {
  type        = list(string)
  description = "Trusted CIDRs allowed to reach 443"
}
