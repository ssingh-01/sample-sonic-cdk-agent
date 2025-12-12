#!/usr/bin/env python3
"""
Apply Black and isort formatting to Python files.
This script will attempt to use the installed black and isort packages,
or provide helpful error messages if they're not available.
"""

import os
import subprocess
import sys
from pathlib import Path


def find_python_files(root_dir):
    """Find all Python files in the repository."""
    python_files = []
    exclude_patterns = [
        "node_modules",
        "cdk.out",
        ".venv",
        "venv",
        "__pycache__",
        ".git",
        "build",
        "dist",
        ".eggs",
    ]
    
    for root, dirs, files in os.walk(root_dir):
        # Remove excluded directories from traversal
        dirs[:] = [d for d in dirs if d not in exclude_patterns]
        
        for file in files:
            if file.endswith(".py"):
                python_files.append(os.path.join(root, file))
    
    return python_files


def check_tool_installed(tool_name):
    """Check if a formatting tool is installed."""
    try:
        result = subprocess.run(
            [sys.executable, "-m", tool_name, "--version"],
            capture_output=True,
            text=True,
            timeout=5
        )
        return result.returncode == 0
    except (subprocess.TimeoutExpired, FileNotFoundError):
        return False


def install_tools():
    """Attempt to install black and isort."""
    print("Attempting to install black and isort...")
    try:
        subprocess.run(
            [sys.executable, "-m", "pip", "install", "--user", "black", "isort"],
            check=True,
            timeout=180
        )
        print("✓ Successfully installed black and isort")
        return True
    except (subprocess.CalledProcessError, subprocess.TimeoutExpired) as e:
        print(f"✗ Failed to install tools: {e}")
        return False


def format_with_isort(files):
    """Sort imports using isort."""
    if not files:
        return True
    
    print(f"\n{'='*50}")
    print("Running isort on {len(files)} files...")
    print(f"{'='*50}\n")
    
    try:
        result = subprocess.run(
            [sys.executable, "-m", "isort"] + files,
            capture_output=True,
            text=True,
            timeout=120
        )
        
        if result.stdout:
            print(result.stdout)
        if result.stderr:
            print(result.stderr, file=sys.stderr)
        
        print("✓ Import sorting complete")
        return result.returncode == 0
    except subprocess.TimeoutExpired:
        print("✗ isort timed out")
        return False
    except Exception as e:
        print(f"✗ Error running isort: {e}")
        return False


def format_with_black(files):
    """Format code using black."""
    if not files:
        return True
    
    print(f"\n{'='*50}")
    print(f"Running black on {len(files)} files...")
    print(f"{'='*50}\n")
    
    try:
        result = subprocess.run(
            [sys.executable, "-m", "black"] + files,
            capture_output=True,
            text=True,
            timeout=120
        )
        
        if result.stdout:
            print(result.stdout)
        if result.stderr:
            print(result.stderr, file=sys.stderr)
        
        print("✓ Code formatting complete")
        return result.returncode == 0
    except subprocess.TimeoutExpired:
        print("✗ black timed out")
        return False
    except Exception as e:
        print(f"✗ Error running black: {e}")
        return False


def main():
    """Main function to format all Python files."""
    print("="*50)
    print("Python Code Formatting with Black and isort")
    print("="*50)
    print()
    
    # Get the repository root
    repo_root = Path(__file__).parent
    os.chdir(repo_root)
    
    # Find all Python files
    print("Finding Python files...")
    python_files = find_python_files(repo_root)
    print(f"Found {len(python_files)} Python files")
    
    if not python_files:
        print("No Python files found!")
        return 0
    
    # Check if tools are installed
    isort_installed = check_tool_installed("isort")
    black_installed = check_tool_installed("black")
    
    print(f"\nisort: {'✓ installed' if isort_installed else '✗ not installed'}")
    print(f"black: {'✓ installed' if black_installed else '✗ not installed'}")
    
    # Try to install if not available
    if not (isort_installed and black_installed):
        print("\nTools not found. Attempting to install...")
        if install_tools():
            isort_installed = check_tool_installed("isort")
            black_installed = check_tool_installed("black")
    
    # Format files
    success = True
    
    if isort_installed:
        success = format_with_isort(python_files) and success
    else:
        print("\n⚠ Skipping isort (not installed)")
        print("  Install with: python3 -m pip install --user isort")
    
    if black_installed:
        success = format_with_black(python_files) and success
    else:
        print("\n⚠ Skipping black (not installed)")
        print("  Install with: python3 -m pip install --user black")
    
    # Summary
    print("\n" + "="*50)
    print("Summary")
    print("="*50)
    print(f"Files processed: {len(python_files)}")
    print(f"Status: {'✓ Success' if success else '✗ Some errors occurred'}")
    
    if not (isort_installed and black_installed):
        print("\n⚠ Some tools were not available.")
        print("To install them, run:")
        print("  python3 -m pip install --user black isort")
    
    return 0 if success else 1


if __name__ == "__main__":
    sys.exit(main())
