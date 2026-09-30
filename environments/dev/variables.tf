variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "allowed_ingress_cidrs" {
  type        = list(string)
  description = "Replace with your office/home IP, e.g. ["203.0.113.10/32"]"
  default     = ["203.0.113.0/24"]
}
