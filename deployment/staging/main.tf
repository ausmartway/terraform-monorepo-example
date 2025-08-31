module "vpc" {
  source = "../../infrastructure/vpc"

  name       = var.vpc_name
  cidr_block = var.vpc_cidr_block
}