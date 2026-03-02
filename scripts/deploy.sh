#!/bin/bash

###############################################################################
# deploy.sh - Automated Terraform/OpenTofu Deployment Script
# 
# This script automates the deployment of the Flask application infrastructure
# Supports both Terraform and OpenTofu
# Usage: ./scripts/deploy.sh
###############################################################################

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Script configuration
TERRAFORM_DIR="./terraform"
REQUIRED_VARS=("region" "ami_id" "key_name" "sg-name" "subnet_az")

# Detect Terraform or OpenTofu
if command -v tofu &> /dev/null; then
    TF_CMD="tofu"
    TF_NAME="OpenTofu"
elif command -v terraform &> /dev/null; then
    TF_CMD="terraform"
    TF_NAME="Terraform"
else
    echo -e "${RED}Error: Neither Terraform nor OpenTofu is installed${NC}"
    echo "Please install one of:"
    echo "  - Terraform: https://www.terraform.io/downloads"
    echo "  - OpenTofu: https://opentofu.org/docs/intro/install"
    exit 1
fi

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Flask App Infrastructure Deployment${NC}"
echo -e "${GREEN}Using: $TF_NAME${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo -e "${RED}Error: AWS CLI is not installed${NC}"
    echo "Please install AWS CLI and configure credentials"
    exit 1
fi

# Check AWS credentials
if ! aws sts get-caller-identity &> /dev/null; then
    echo -e "${RED}Error: AWS credentials not configured${NC}"
    echo "Please run 'aws configure' to set up your credentials"
    exit 1
fi

echo -e "${GREEN}✓ Prerequisites check passed${NC}\n"

# Navigate to Terraform directory
cd "$TERRAFORM_DIR" || exit 1

# Check if terraform.tfvars exists
if [ ! -f "terraform.tfvars" ]; then
    echo -e "${YELLOW}Warning: terraform.tfvars not found${NC}"
    echo "Please create terraform.tfvars from terraform.tfvars.example"
    echo "Command: cp terraform.tfvars.example terraform.tfvars"
    exit 1
fi

echo -e "${GREEN}Step 1: Initializing $TF_NAME...${NC}"
$TF_CMD init

echo -e "\n${GREEN}Step 2: Validating configuration...${NC}"
$TF_CMD validate

echo -e "\n${GREEN}Step 3: Planning deployment...${NC}"
$TF_CMD plan -out=tfplan

echo -e "\n${YELLOW}Review the plan above. Do you want to continue? (yes/no)${NC}"
read -r response

if [ "$response" != "yes" ]; then
    echo -e "${RED}Deployment cancelled${NC}"
    rm -f tfplan
    exit 0
fi

echo -e "\n${GREEN}Step 4: Applying changes...${NC}"
$TF_CMD apply tfplan

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}Deployment Complete!${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Display outputs
echo -e "${GREEN}Application URL:${NC}"
$TF_CMD output

echo -e "\n${YELLOW}Note: It may take a few minutes for the application to be fully deployed${NC}"
echo -e "${YELLOW}Allow time for provisioners to install dependencies and start the Flask app${NC}\n"

# Cleanup
rm -f tfplan

exit 0
