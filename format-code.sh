#!/bin/bash

# ESLint and Prettier Code Formatting Script
# This script installs dependencies and formats all JavaScript, TypeScript, JSX, and TSX files

set -e

echo "========================================="
echo "ESLint and Prettier Setup and Formatting"
echo "========================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "Error: Node.js is not installed."
    echo "Please install Node.js first:"
    echo "  - Amazon Linux: sudo dnf install -y nodejs npm"
    echo "  - Ubuntu/Debian: sudo apt-get install -y nodejs npm"
    echo "  - macOS: brew install node"
    echo "  - Or use NVM: curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash"
    exit 1
fi

echo "Node.js version: $(node --version)"
echo "npm version: $(npm --version)"
echo ""

# Install dependencies
echo "Installing dependencies..."
npm install

echo ""
echo "Installing workspace dependencies..."
cd cdk && npm install && cd ..
cd frontend && npm install && cd ..

echo ""
echo "========================================="
echo "Running ESLint and Prettier"
echo "========================================="
echo ""

# Run linting with auto-fix
echo "Fixing linting issues..."
npm run lint:fix || echo "Some linting issues may require manual intervention"

echo ""
echo "Formatting code..."
npm run format

echo ""
echo "========================================="
echo "Verification"
echo "========================================="
echo ""

# Check formatting
echo "Checking code formatting..."
npm run format:check

echo ""
echo "Running linter..."
npm run lint

echo ""
echo "========================================="
echo "Complete!"
echo "========================================="
echo ""
echo "All JavaScript, TypeScript, JSX, and TSX files have been formatted."
echo ""
echo "You can now:"
echo "  - Run 'npm run lint' to check for issues"
echo "  - Run 'npm run lint:fix' to auto-fix issues"
echo "  - Run 'npm run format' to format all files"
echo "  - Run 'npm run format:check' to verify formatting"
echo ""
echo "Configure your IDE to use ESLint and Prettier for automatic formatting on save."
