variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_cidrs" {
  description = "Map of environment to VPC CIDR blocks"
  type        = map(string)
  default = {
    dev     = "10.0.0.0/16"
    staging = "10.1.0.0/16"
    prod    = "10.2.0.0/16"
  }
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}
