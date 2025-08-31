variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "testing-vpc"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.2.0.0/16"
}