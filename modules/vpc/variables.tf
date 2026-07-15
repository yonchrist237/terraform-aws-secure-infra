variable "name_prefix" {
  type        = string
  description = "Prefix used to name all resources"
}

variable "cidr_block" {
  type        = string
  description = "VPC CIDR block"
}

variable "availability_zones" {
  type        = list(string)
  description = "AZs used for subnets"
}

variable "flow_log_retention_days" {
  type        = number
  description = "CloudWatch retention for VPC flow logs"
  default     = 90
}
