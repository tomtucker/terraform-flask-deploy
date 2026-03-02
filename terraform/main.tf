# Main Terraform/OpenTofu Configuration
# This file orchestrates all modules to deploy the Flask application infrastructure
# Compatible with both Terraform (1.0+) and OpenTofu (1.6+)

terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Local variables
locals {
  project_name = "flask-app"
  subnet_cidr  = cidrsubnet(var.vpc-cidr, 8, 1)  # Creates 10.0.1.0/24 from 10.0.0.0/16
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  project_name = local.project_name
  vpc_cidr     = var.vpc-cidr
  subnet_cidr  = local.subnet_cidr
  subnet_az    = var.subnet_az
}

# Security Module
module "security" {
  source = "./modules/security"

  project_name = local.project_name
  vpc_id       = module.networking.vpc_id
  sg_name      = var.sg-name
  key_name     = var.key_name
  public_key   = var.public_key
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  project_name       = local.project_name
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  key_name           = module.security.key_pair_name
  security_group_id  = module.security.security_group_id
  subnet_id          = module.networking.subnet_id
  ssh_user           = var.ssh_user
  private_key_path   = var.private_key_path
  app_source_path    = var.app_source_path
  template_source_path = var.template_source_path

  depends_on = [
    module.networking,
    module.security
  ]
}
