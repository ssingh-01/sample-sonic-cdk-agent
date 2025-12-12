#!/bin/bash

# Black and isort Python Code Formatting Script
# This script installs dependencies and formats all Python files

set -e

echo "========================================="
echo "Black and isort Setup and Formatting"
echo "========================================="
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is not installed."
    echo "Please install Python 3 first."
    exit 1
fi

echo "Python version: $(python3 --version)"
echo ""

# Install black and isort if not already installed
echo "Installing/updating black and isort..."
python3 -m pip install --user black isort --quiet || {
    echo "Warning: Could not install via pip. Trying alternative method..."
    python3 -m ensurepip --default-pip 2>/dev/null || true
    python3 -m pip install --user black isort --quiet || {
        echo "Error: Failed to install black and isort."
        echo "Please install them manually:"
        echo "  python3 -m pip install black isort"
        exit 1
    }
}

echo ""

# Ensure the binaries are in PATH
export PATH="$HOME/.local/bin:$PATH"

# Verify installation
if ! command -v black &> /dev/null && ! python3 -m black --version &> /dev/null; then
    echo "Error: black is not available after installation."
    echo "Please try installing manually: python3 -m pip install --user black"
    exit 1
fi

if ! command -v isort &> /dev/null && ! python3 -m isort --version &> /dev/null; then
    echo "Error: isort is not available after installation."
    echo "Please try installing manually: python3 -m pip install --user isort"
    exit 1
fi

echo "Black version: $(python3 -m black --version 2>/dev/null || black --version)"
echo "isort version: $(python3 -m isort --version 2>/dev/null || isort --version)"
echo ""

echo "========================================="
echo "Running isort (import sorting)"
echo "========================================="
echo ""

# Find all Python files and run isort
echo "Sorting imports in all Python files..."
if command -v isort &> /dev/null; then
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs isort
else
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs python3 -m isort
fi

echo ""
echo "========================================="
echo "Running Black (code formatting)"
echo "========================================="
echo ""

# Find all Python files and run black
echo "Formatting all Python files..."
if command -v black &> /dev/null; then
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs black
else
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs python3 -m black
fi

echo ""
echo "========================================="
echo "Verification"
echo "========================================="
echo ""

# Check formatting
echo "Checking code formatting..."
if command -v black &> /dev/null; then
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs black --check || {
        echo "Note: Some files would be reformatted. Run the script again to fix."
    }
else
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs python3 -m black --check || {
        echo "Note: Some files would be reformatted. Run the script again to fix."
    }
fi

echo ""

echo "Checking import sorting..."
if command -v isort &> /dev/null; then
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs isort --check-only || {
        echo "Note: Some files would be reformatted. Run the script again to fix."
    }
else
    find . -name "*.py" -not -path "*/node_modules/*" -not -path "*/cdk.out/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/__pycache__/*" | xargs python3 -m isort --check-only || {
        echo "Note: Some files would be reformatted. Run the script again to fix."
    }
fi

echo ""
echo "========================================="
echo "Complete!"
echo "========================================="
echo ""
echo "All Python files have been formatted with Black and isort."
echo ""
echo "You can now:"
echo "  - Run 'python3 -m black .' to format all Python files"
echo "  - Run 'python3 -m black --check .' to verify formatting"
echo "  - Run 'python3 -m isort .' to sort all imports"
echo "  - Run 'python3 -m isort --check-only .' to verify import sorting"
echo ""
echo "Configure your IDE to use Black and isort for automatic formatting on save."
echo ""
