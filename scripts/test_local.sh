#!/bin/bash

###############################################################################
# test_local.sh - Test Flask Application Locally with Virtual Environment
# 
# This script sets up a virtual environment and runs the Flask app locally
# 
# Notes:
# - Uses port 8000 to avoid macOS AirPlay Receiver conflict (port 5000)
# - Disables Flask auto-reloader (use_reloader=False) for script compatibility
# 
# Usage: ./scripts/test_local.sh
###############################################################################

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VENV_DIR="$PROJECT_ROOT/venv"
APP_DIR="$PROJECT_ROOT/app"

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Flask App Local Testing${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Check if Python3 is installed
if ! command -v python3 &> /dev/null; then
    echo -e "${YELLOW}Error: Python3 is not installed${NC}"
    exit 1
fi

echo -e "${GREEN}Step 1: Setting up virtual environment...${NC}"

# Create virtual environment if it doesn't exist
if [ ! -d "$VENV_DIR" ]; then
    echo "Creating virtual environment..."
    python3 -m venv "$VENV_DIR"
else
    echo "Virtual environment already exists"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source "$VENV_DIR/bin/activate"

echo -e "\n${GREEN}Step 2: Installing dependencies...${NC}"
pip install --upgrade pip > /dev/null 2>&1
pip install -r "$APP_DIR/requirements.txt"

echo -e "\n${GREEN}Step 3: Starting Flask application...${NC}"
echo -e "${YELLOW}Application will run on http://localhost:8000${NC}"
echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}\n"

# Run Flask app on port 8000
# - Port 8000 avoids macOS AirPlay Receiver conflict (port 5000)
# - use_reloader=False required when running from here-documents
#   (Flask auto-reloader can't restart properly in this context)
cd "$APP_DIR"
python3 << 'EOF'
import sys
sys.path.insert(0, '.')
from flask import Flask, render_template

app = Flask(__name__)

@app.route('/')
def home():
    return render_template('index.html')

if __name__ == '__main__':
    print("✓ Flask app starting on http://localhost:8000")
    print("✓ Open http://localhost:8000 in your browser")
    print("✓ Press Ctrl+C to stop\n")
    # use_reloader=False: Prevents reloader issues when running from scripts
    app.run(debug=True, port=8000, host='0.0.0.0', use_reloader=False)
EOF

# Deactivate on exit
deactivate 2>/dev/null || true
