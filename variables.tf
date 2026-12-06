variable "aws_region" {
  description = "AWS region to deploy the baseline into."
  type        = string
  default     = "ap-southeast-2"
}

variable "environment" {
  description = "Environment tag (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type for the baseline Linux host."
  type        = string
  default     = "t3.small"
}
