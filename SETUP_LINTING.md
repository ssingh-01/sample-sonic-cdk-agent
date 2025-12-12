# ESLint and Prettier Setup Instructions

This repository has been configured with ESLint and Prettier for consistent code formatting across JavaScript, TypeScript, JSX, and TSX files.

## Configuration Files

The following configuration files have been created:

- `.eslintrc.json` - ESLint configuration with TypeScript, React, and Node.js best practices
- `.prettierrc.json` - Prettier formatting rules
- `.eslintignore` - Files and directories to exclude from linting
- `.prettierignore` - Files and directories to exclude from formatting

## Installation

To install the required dependencies, run:

```bash
npm install
```

This will install all the necessary packages defined in `package.json`:

- `eslint` - Core ESLint linter
- `prettier` - Code formatter
- `@typescript-eslint/parser` - TypeScript parser for ESLint
- `@typescript-eslint/eslint-plugin` - TypeScript-specific linting rules
- `eslint-config-prettier` - Disables ESLint rules that conflict with Prettier
- `eslint-plugin-prettier` - Runs Prettier as an ESLint rule
- `eslint-plugin-import` - Helps validate proper imports
- `eslint-plugin-node` - Node.js-specific linting rules

## Usage

### Linting

To lint all files in the project:

```bash
npm run lint
```

To automatically fix linting issues:

```bash
npm run lint:fix
```

### Formatting

To format all files in the project:

```bash
npm run format
```

To check formatting without making changes:

```bash
npm run format:check
```

### Per-Workspace Commands

You can also run linting and formatting in specific workspaces:

**CDK workspace:**
```bash
cd cdk
npm run lint
npm run lint:fix
npm run format
npm run format:check
```

**Frontend workspace:**
```bash
cd frontend
npm run lint
npm run lint:fix
npm run format
npm run format:check
```

## IDE Integration

### VS Code

Install the following extensions:

- ESLint (dbaeumer.vscode-eslint)
- Prettier - Code formatter (esbenp.prettier-vscode)

Add to your `.vscode/settings.json`:

```json
{
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": true
  },
  "eslint.validate": [
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact"
  ]
}
```

### Other IDEs

- **WebStorm/IntelliJ**: ESLint and Prettier are supported out of the box. Enable them in Settings > Languages & Frameworks > JavaScript > Code Quality Tools
- **Vim/Neovim**: Use plugins like ALE, coc-eslint, or vim-prettier
- **Sublime Text**: Use SublimeLinter-eslint and JsPrettier packages

## Configuration Details

### ESLint Rules

The ESLint configuration follows these principles:

- **Recommended** rules from ESLint and TypeScript ESLint
- **Import organization** with automatic sorting
- **Prettier integration** to avoid conflicts
- **TypeScript-aware** parsing and linting
- **Flexible** with `any` types (warnings instead of errors)
- **Unused variables** detection (with underscore prefix escape hatch)

### Prettier Rules

The Prettier configuration uses industry-standard settings:

- **Semicolons**: Always include
- **Quotes**: Single quotes for JS/TS, double quotes for JSX
- **Print width**: 100 characters
- **Tab width**: 2 spaces
- **Trailing commas**: ES5-compatible
- **Arrow function parentheses**: Always include
- **Line endings**: LF (Unix-style)

## Pre-commit Hooks (Optional)

To automatically lint and format code before committing, you can install Husky and lint-staged:

```bash
npm install --save-dev husky lint-staged
npx husky install
npx husky add .husky/pre-commit "npx lint-staged"
```

Add to `package.json`:

```json
{
  "lint-staged": {
    "*.{js,jsx,ts,tsx}": [
      "eslint --fix",
      "prettier --write"
    ],
    "*.{json,css,md}": [
      "prettier --write"
    ]
  }
}
```

## Troubleshooting

### Node.js Installation

If Node.js is not installed, you can install it using:

**Amazon Linux 2023:**
```bash
sudo dnf install -y nodejs npm
```

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install -y nodejs npm
```

**macOS:**
```bash
brew install node
```

**Or use NVM (Node Version Manager):**
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install 20
nvm use 20
```

### Common Issues

1. **"Cannot find module" errors**: Run `npm install` in the root directory
2. **TypeScript parsing errors**: Ensure `tsconfig.json` paths are correct in `.eslintrc.json`
3. **Conflicting rules**: Check that `eslint-config-prettier` is the last item in `extends` array

## Manual Formatting (Fallback)

If you cannot install Node.js/npm immediately, you can manually format files following these guidelines:

- Use 2 spaces for indentation (no tabs)
- Use single quotes for strings in JS/TS files
- Add semicolons at the end of statements
- Keep lines under 100 characters
- Add trailing commas in arrays and objects (where supported)
- Use consistent spacing around brackets and parentheses

## Next Steps

After installation:

1. Run `npm install` in the project root
2. Run `npm run lint:fix` to automatically fix linting issues
3. Run `npm run format` to format all files
4. Set up your IDE with ESLint and Prettier extensions
5. Consider adding pre-commit hooks for automatic checking
