# Python Code Formatting Setup

This repository is configured with **Black** and **isort** for consistent Python code formatting and import organization.

## Configuration

### Files Added

1. **`pyproject.toml`** - Main configuration file for Black and isort
2. **`dev-requirements.txt`** - Development dependencies (Black and isort)
3. **`format-python.sh`** - Bash script to format all Python files
4. **`apply_formatting.py`** - Python script to apply formatting programmatically

### Black Configuration

Black is configured with the following settings in `pyproject.toml`:

- **Line length**: 88 characters (Black's default)
- **Target Python version**: Python 3.13
- **Exclusions**: node_modules, .venv, cdk.out, build directories, etc.

### isort Configuration

isort is configured to be compatible with Black:

- **Profile**: black (ensures compatibility)
- **Line length**: 88 characters
- **Multi-line output**: 3 (vertical hanging indent)
- **Import sections**: FUTURE, STDLIB, THIRDPARTY, FIRSTPARTY, LOCALFOLDER
- **Known first-party**: backend, tools
- **Known third-party**: aws_sdk_bedrock_runtime, boto3, websockets, etc.

## Installation

### Option 1: Using pip (Recommended)

```bash
# Install development dependencies
python3 -m pip install --user -r dev-requirements.txt

# Or install individually
python3 -m pip install --user black isort
```

### Option 2: Using the script

```bash
# The format-python.sh script will attempt to install the tools
chmod +x format-python.sh
./format-python.sh
```

## Usage

### Format All Python Files

#### Using the bash script (recommended):

```bash
./format-python.sh
```

#### Using the Python script:

```bash
python3 apply_formatting.py
```

#### Using Black directly:

```bash
# Format all Python files
python3 -m black .

# Check what would be changed without modifying files
python3 -m black --check .

# Format specific file or directory
python3 -m black backend/
```

#### Using isort directly:

```bash
# Sort imports in all Python files
python3 -m isort .

# Check what would be changed without modifying files
python3 -m isort --check-only .

# Sort imports in specific file or directory
python3 -m isort backend/
```

### Format Specific Files

```bash
# Format a single file
python3 -m black backend/cognito.py
python3 -m isort backend/cognito.py

# Format multiple files
python3 -m black backend/*.py
python3 -m isort backend/*.py
```

## Integration with IDEs

### VS Code

Add to your `.vscode/settings.json`:

```json
{
  "[python]": {
    "editor.defaultFormatter": "ms-python.black-formatter",
    "editor.formatOnSave": true,
    "editor.codeActionsOnSave": {
      "source.organizeImports": true
    }
  },
  "isort.args": ["--profile", "black"]
}
```

Install the extensions:
- **Black Formatter** (`ms-python.black-formatter`)
- **isort** (`ms-python.isort`)

### PyCharm

1. Go to **Settings** → **Tools** → **Black**
2. Enable **"On code reformat"** and **"On save"**
3. Go to **Settings** → **Tools** → **isort**
4. Enable **"Run isort on save"**

### Vim/Neovim

Add to your config:

```vim
" For vim-plug
Plug 'psf/black', { 'branch': 'stable' }
Plug 'fisadev/vim-isort'

" Auto-format on save
autocmd BufWritePre *.py execute ':Black'
autocmd BufWritePre *.py execute ':Isort'
```

## Pre-commit Hook (Optional)

To automatically format code before committing, create `.git/hooks/pre-commit`:

```bash
#!/bin/bash
# Run isort and black on staged Python files

# Find staged Python files
STAGED_FILES=$(git diff --cached --name-only --diff-filter=ACM | grep '\.py$')

if [ -n "$STAGED_FILES" ]; then
    echo "Running isort on staged files..."
    python3 -m isort $STAGED_FILES
    
    echo "Running black on staged files..."
    python3 -m black $STAGED_FILES
    
    # Re-add formatted files
    git add $STAGED_FILES
fi

exit 0
```

Make it executable:

```bash
chmod +x .git/hooks/pre-commit
```

## CI/CD Integration

### GitHub Actions

Add to `.github/workflows/python-lint.yml`:

```yaml
name: Python Linting

on: [push, pull_request]

jobs:
  lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.13'
      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install black isort
      - name: Check formatting with Black
        run: black --check .
      - name: Check imports with isort
        run: isort --check-only .
```

## Troubleshooting

### Black and isort not found

If you get "command not found" errors:

1. Ensure they're installed:
   ```bash
   python3 -m pip install --user black isort
   ```

2. Add to your PATH:
   ```bash
   export PATH="$HOME/.local/bin:$PATH"
   ```

3. Use the module syntax:
   ```bash
   python3 -m black .
   python3 -m isort .
   ```

### Network/Installation Issues

If pip installation fails due to network issues:

1. Check your network connection
2. Try using a mirror or proxy
3. Install from a requirements file that's already downloaded
4. Contact your system administrator

### Conflicting Formatters

If you have other formatters (autopep8, yapf) configured, disable them to avoid conflicts:

```bash
# Remove other formatters
python3 -m pip uninstall autopep8 yapf
```

## Best Practices

1. **Run formatters before committing**: Always format your code before creating a commit
2. **Use IDE integration**: Configure your IDE to format on save
3. **Keep config in sync**: Don't modify Black/isort settings without team discussion
4. **Don't disable formatting**: Avoid `# fmt: off` comments unless absolutely necessary

## Resources

- [Black Documentation](https://black.readthedocs.io/)
- [isort Documentation](https://pycqa.github.io/isort/)
- [PEP 8 Style Guide](https://peps.python.org/pep-0008/)

## Support

For issues or questions about the formatting setup:
1. Check this documentation
2. Review the configuration in `pyproject.toml`
3. Consult the official Black and isort documentation
4. Ask the team for help
