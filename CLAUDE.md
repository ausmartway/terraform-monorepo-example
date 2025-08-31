# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Structure

This is a minimal Terraform monorepo for banking environments with:

- `infrastructure/vpc/` - Reusable minimal VPC module
- `deployment/` - Environment-specific deployments using the VPC module:
  - `development/` - Development environment (10.1.0.0/16)
  - `testing/` - Testing environment (10.2.0.0/16) 
  - `staging/` - Staging environment (10.3.0.0/16)
  - `production/` - Production environment (10.4.0.0/16)
  - `disaster-recovery/` - DR environment (10.5.0.0/16)

## Common Terraform Commands

Navigate to specific environment directories to run these commands:

```bash
# Initialize Terraform
cd deployment/development
terraform init

# Plan changes
terraform plan

# Apply changes
terraform apply

# Destroy resources
terraform destroy
```

## Development Workflow

1. Navigate to the specific environment directory
2. Run `terraform init` to initialize
3. Run `terraform plan` to preview changes
4. Run `terraform apply` to deploy
5. Use `terraform destroy` to clean up resources

## Module Usage

The VPC module accepts:
- `name` - Name tag for the VPC
- `cidr_block` - VPC CIDR block

Each environment has default values configured in their `variables.tf` files.