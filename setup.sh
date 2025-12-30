#!/bin/bash

# Terraform 30 Days Learning - Repository Setup Script
# This script helps you get started quickly with the learning repository

set -e

echo "🚀 Terraform 30 Days Learning - Setup Script"
echo "=============================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Terraform is installed
echo "📦 Checking prerequisites..."
if ! command -v terraform &> /dev/null; then
    echo -e "${RED}❌ Terraform is not installed${NC}"
    echo "Please install Terraform first:"
    echo "  macOS: brew tap hashicorp/tap && brew install hashicorp/tap/terraform"
    echo "  Linux: https://developer.hashicorp.com/terraform/downloads"
    exit 1
else
    echo -e "${GREEN}✅ Terraform is installed:${NC} $(terraform version | head -n 1)"
fi

# Check if Git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Git is not installed${NC}"
    echo "Please install Git first"
    exit 1
else
    echo -e "${GREEN}✅ Git is installed:${NC} $(git --version)"
fi

# Check if AWS CLI is installed (optional)
if command -v aws &> /dev/null; then
    echo -e "${GREEN}✅ AWS CLI is installed:${NC} $(aws --version)"
else
    echo -e "${YELLOW}⚠️  AWS CLI not found (optional, but recommended)${NC}"
fi

echo ""
echo "🔧 Setting up Terraform alias..."

# Detect shell and add alias
SHELL_CONFIG=""
if [ -n "$BASH_VERSION" ]; then
    SHELL_CONFIG="$HOME/.bashrc"
elif [ -n "$ZSH_VERSION" ]; then
    SHELL_CONFIG="$HOME/.zshrc"
fi

if [ -n "$SHELL_CONFIG" ]; then
    if grep -q "alias tf='terraform'" "$SHELL_CONFIG"; then
        echo -e "${GREEN}✅ Terraform alias already exists${NC}"
    else
        echo "alias tf='terraform'" >> "$SHELL_CONFIG"
        echo -e "${GREEN}✅ Added 'tf' alias to $SHELL_CONFIG${NC}"
        echo -e "${YELLOW}⚠️  Run 'source $SHELL_CONFIG' or restart your terminal${NC}"
    fi
fi

echo ""
echo "📚 Installing Terraform autocomplete..."
if terraform -install-autocomplete 2>&1 | grep -q "already installed"; then
    echo -e "${GREEN}✅ Terraform autocomplete already installed${NC}"
else
    terraform -install-autocomplete
    echo -e "${GREEN}✅ Terraform autocomplete installed${NC}"
fi

echo ""
echo "📁 Creating workspace structure..."
mkdir -p day-02-providers/examples
mkdir -p day-03-resources/examples
mkdir -p projects
echo -e "${GREEN}✅ Workspace directories created${NC}"

echo ""
echo "🎉 Setup Complete!"
echo ""
echo "📋 Next Steps:"
echo "  1. Navigate to day-01-iac-introduction: cd day-01-iac-introduction"
echo "  2. Read the comprehensive guide: cat README.md"
echo "  3. Review key takeaways: cat notes.md"
echo "  4. Start with Day 1 tasks!"
echo ""
echo "💡 Quick Tips:"
echo "  - Use 'tf' instead of 'terraform' (alias configured)"
echo "  - Press TAB for command autocomplete"
echo "  - Check resources/ folder for cheatsheets"
echo ""
echo -e "${GREEN}Happy Learning! 🚀${NC}"
