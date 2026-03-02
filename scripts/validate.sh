#!/bin/bash

###############################################################################
# validate.sh - Pre-deployment Validation Script
# 
# This script validates your configuration before deployment
# Usage: ./scripts/validate.sh
###############################################################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Script configuration
TERRAFORM_DIR="./terraform"
APP_DIR="./app"
ERROR_COUNT=0

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Pre-deployment Validation${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Function to report errors
report_error() {
    echo -e "${RED}✗ $1${NC}"
    ((ERROR_COUNT++))
}

# Function to report success
report_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# Function to report warnings
report_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

echo "Checking prerequisites..."

# Check Terraform or OpenTofu installation
if command -v tofu &> /dev/null; then
    TF_CMD="tofu"
    TF_VERSION=$(tofu version | head -n1)
    report_success "OpenTofu is installed: $TF_VERSION"
elif command -v terraform &> /dev/null; then
    TF_CMD="terraform"
    TF_VERSION=$(terraform version | head -n1)
    report_success "Terraform is installed: $TF_VERSION"
else
    TF_CMD="terraform"
    report_error "Neither Terraform nor OpenTofu is installed"
fi

# Check AWS CLI installation
if command -v aws &> /dev/null; then
    AWS_VERSION=$(aws --version)
    report_success "AWS CLI is installed: $AWS_VERSION"
else
    report_error "AWS CLI is not installed"
fi

# Check AWS credentials
if aws sts get-caller-identity &> /dev/null 2>&1; then
    AWS_ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
    report_success "AWS credentials configured (Account: $AWS_ACCOUNT)"
else
    report_error "AWS credentials not configured properly"
fi

echo -e "\nChecking files..."

# Check if terraform.tfvars exists
if [ -f "$TERRAFORM_DIR/terraform.tfvars" ]; then
    report_success "terraform.tfvars found"
    
    # Check for required variables
    REQUIRED_VARS=("region" "ami_id" "key_name" "sg-name" "subnet_az")
    for var in "${REQUIRED_VARS[@]}"; do
        if grep -q "^$var" "$TERRAFORM_DIR/terraform.tfvars"; then
            report_success "Required variable '$var' is defined"
        else
            report_error "Required variable '$var' is missing"
        fi
    done
else
    report_error "terraform.tfvars not found. Copy from terraform.tfvars.example"
fi

# Check if Flask app exists
if [ -f "$APP_DIR/app.py" ]; then
    report_success "Flask application found"
else
    report_error "Flask application (app.py) not found"
fi

# Check if templates exist
if [ -f "$APP_DIR/templates/index.html" ]; then
    report_success "HTML template found"
else
    report_error "HTML template not found"
fi

# Check Python installation
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    report_success "Python is installed: $PYTHON_VERSION"
else
    report_warning "Python3 is not installed locally (not required for deployment)"
fi

echo -e "\nValidating configuration..."

cd "$TERRAFORM_DIR" || exit 1

# Initialize if needed
if [ ! -d ".terraform" ] && [ ! -d ".opentofu" ]; then
    echo "Initializing $TF_CMD..."
    $TF_CMD init > /dev/null 2>&1
fi

# Validate configuration
if $TF_CMD validate > /dev/null 2>&1; then
    report_success "Configuration is valid"
else
    report_error "Configuration has errors"
    $TF_CMD validate
fi

# Format check
if $TF_CMD fmt -check > /dev/null 2>&1; then
    report_success "Configuration files are properly formatted"
else
    report_warning "Configuration files need formatting (run: $TF_CMD fmt)"
fi

cd - > /dev/null

echo -e "\n${GREEN}========================================${NC}"
if [ $ERROR_COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ Validation passed! Ready to deploy${NC}"
    echo -e "${GREEN}========================================${NC}\n"
    echo "Run './scripts/deploy.sh' to deploy the infrastructure"
    exit 0
else
    echo -e "${RED}✗ Validation failed with $ERROR_COUNT error(s)${NC}"
    echo -e "${RED}========================================${NC}\n"
    echo "Please fix the errors above before deploying"
    exit 1
fi
