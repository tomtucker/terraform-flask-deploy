#!/bin/bash

###############################################################################
# destroy.sh - Automated Terraform/OpenTofu Destroy Script
# 
# This script safely destroys all infrastructure created by Terraform/OpenTofu
# Usage: ./scripts/destroy.sh
###############################################################################

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Script configuration
TERRAFORM_DIR="./terraform"

# Detect Terraform or OpenTofu
if command -v tofu &> /dev/null; then
    TF_CMD="tofu"
    TF_NAME="OpenTofu"
elif command -v terraform &> /dev/null; then
    TF_CMD="terraform"
    TF_NAME="Terraform"
else
    echo -e "${RED}Error: Neither Terraform nor OpenTofu is installed${NC}"
    exit 1
fi

echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}Flask App Infrastructure Destruction${NC}"
echo -e "${YELLOW}Using: $TF_NAME${NC}"
echo -e "${YELLOW}========================================${NC}\n"

# Navigate to Terraform directory
cd "$TERRAFORM_DIR" || exit 1

# Check if Terraform/OpenTofu is initialized
if [ ! -d ".terraform" ] && [ ! -d ".opentofu" ]; then
    echo -e "${RED}Error: $TF_NAME not initialized${NC}"
    echo "Please run ./scripts/deploy.sh first or '$TF_CMD init' manually"
    exit 1
fi

echo -e "${YELLOW}⚠️  WARNING: This will destroy all infrastructure!${NC}"
echo -e "${YELLOW}This includes:${NC}"
echo "  - EC2 instances"
echo "  - VPC and networking components"
echo "  - Security groups"
echo "  - All associated resources"
echo ""
echo -e "${RED}This action cannot be undone!${NC}\n"

echo -e "${YELLOW}Are you absolutely sure you want to continue? (type 'destroy' to confirm)${NC}"
read -r response

if [ "$response" != "destroy" ]; then
    echo -e "${GREEN}Destruction cancelled - no changes made${NC}"
    exit 0
fi

echo -e "\n${RED}Step 1: Planning destruction...${NC}"
$TF_CMD plan -destroy

echo -e "\n${RED}Step 2: Destroying infrastructure...${NC}"
$TF_CMD destroy -auto-approve

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}All infrastructure destroyed${NC}"
echo -e "${GREEN}========================================${NC}\n"

echo -e "${YELLOW}Note: Some resources may take a few minutes to fully terminate${NC}\n"

exit 0
