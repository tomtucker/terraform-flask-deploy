#!/bin/bash

###############################################################################
# setup_venv.sh - Set up Python Virtual Environment
# 
# This script creates and configures a virtual environment for local development
# Usage: source ./scripts/setup_venv.sh
###############################################################################

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_DIR="$PROJECT_ROOT/venv"
APP_DIR="$PROJECT_ROOT/app"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}Setting up Python virtual environment...${NC}\n"

# Create venv if it doesn't exist
if [ ! -d "$VENV_DIR" ]; then
    echo "Creating virtual environment..."
    python3 -m venv "$VENV_DIR"
    echo -e "${GREEN}✓ Virtual environment created${NC}"
else
    echo -e "${YELLOW}Virtual environment already exists${NC}"
fi

# Activate venv
echo "Activating virtual environment..."
source "$VENV_DIR/bin/activate"

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip > /dev/null 2>&1

# Install dependencies
if [ -f "$APP_DIR/requirements.txt" ]; then
    echo "Installing dependencies from requirements.txt..."
    pip install -r "$APP_DIR/requirements.txt"
    echo -e "${GREEN}✓ Dependencies installed${NC}"
fi

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}Virtual Environment Ready!${NC}"
echo -e "${GREEN}========================================${NC}\n"

echo "Virtual environment: $VENV_DIR"
echo "Python: $(which python)"
echo "Python version: $(python --version)"
echo ""
echo "Installed packages:"
pip list --format=columns | head -10
echo ""
echo -e "${YELLOW}To deactivate later, run: deactivate${NC}"
echo -e "${YELLOW}To test Flask app, run: ./scripts/test_local.sh${NC}\n"

# Note: When sourced, the venv stays active in the current shell
