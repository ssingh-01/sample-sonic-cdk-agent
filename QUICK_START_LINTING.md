# Quick Start Guide - ESLint & Prettier

## TL;DR - Get Started in 3 Commands

```bash
npm install                    # Install all dependencies
npm run format                 # Format all files
npm run lint:fix               # Fix linting issues
```

## One-Command Setup & Format

```bash
./format-code.sh
```

## Daily Usage

### Before Committing Code

```bash
npm run lint:fix    # Fix linting issues
npm run format      # Format code
```

### Check Without Changing

```bash
npm run lint            # Check for linting issues
npm run format:check    # Verify formatting
```

## IDE Setup (One-Time)

### VS Code
1. Install extensions: ESLint + Prettier
2. Copy `.vscode.settings.json.example` to `.vscode/settings.json`
3. Restart VS Code
4. Code will auto-format on save! ✨

### WebStorm/IntelliJ
1. Settings → Languages & Frameworks → JavaScript → Code Quality Tools → ESLint ✓
2. Settings → Languages & Frameworks → JavaScript → Prettier ✓
3. Enable "Run on save" for both
4. Done! ✨

## What Gets Formatted?

- ✅ All `.js` files (Frontend JavaScript)
- ✅ All `.ts` files (TypeScript CDK)
- ✅ All `.jsx` files (React components, if any)
- ✅ All `.tsx` files (React TypeScript, if any)
- ✅ JSON, CSS, and Markdown files

## What Gets Ignored?

- ❌ `node_modules/`
- ❌ `cdk.out/`
- ❌ `dist/` and `build/`
- ❌ `*.min.js`
- ❌ Coverage and log files

## Formatting Rules (Quick Reference)

```javascript
// ✅ Good - Single quotes, 2 spaces, semicolons
const greeting = 'Hello, World!';
const name = 'Developer';

function greet(user) {
  return `${greeting} ${user}`;
}

// ✅ Good - Import organization
import * as cdk from 'aws-cdk-lib';
import { S3 } from 'aws-sdk';

import { MyStack } from './my-stack';

// ✅ Good - Trailing commas
const config = {
  name: 'app',
  version: '1.0.0',  // ← trailing comma
};

// ❌ Bad - Double quotes, no semicolons, wrong indentation
const greeting = "Hello, World!"
const name = "Developer"

function greet(user) {
return `${greeting} ${user}`
}
```

## Common Issues & Fixes

### "Cannot find module 'eslint'"
```bash
npm install  # Install dependencies first
```

### "Parsing error: Cannot read file"
```bash
# Make sure tsconfig.json exists
cd cdk && npm install
```

### Format a Single File
```bash
npx prettier --write src/main.js
npx eslint --fix src/main.js
```

### Format Specific Directory
```bash
npx prettier --write "frontend/**/*.js"
npx eslint --fix "frontend/**/*.js"
```

## Pre-commit Hook (Optional but Recommended)

Automatically lint and format before every commit:

```bash
npm install --save-dev husky lint-staged
npx husky install
npx husky add .husky/pre-commit "npx lint-staged"
```

Add to `package.json`:
```json
{
  "lint-staged": {
    "*.{js,jsx,ts,tsx}": ["eslint --fix", "prettier --write"],
    "*.{json,css,md}": ["prettier --write"]
  }
}
```

## Scripts Available

| Command | Description | When to Use |
|---------|-------------|-------------|
| `npm run lint` | Check for issues | Before committing |
| `npm run lint:fix` | Auto-fix issues | Before committing |
| `npm run format` | Format all files | Before committing |
| `npm run format:check` | Verify formatting | In CI/CD |

## Workspace-Specific Commands

### CDK Workspace
```bash
cd cdk
npm run lint        # Lint TypeScript files
npm run format      # Format CDK code
```

### Frontend Workspace
```bash
cd frontend
npm run lint        # Lint JavaScript files
npm run format      # Format frontend code
```

## Need Help?

- 📖 Full documentation: See `SETUP_LINTING.md`
- 🐛 Found an issue? Check `.eslintrc.json` configuration
- 💅 Formatting looks wrong? Check `.prettierrc.json` settings
- 🤔 Still stuck? Run `npm run lint -- --debug` for details

## Example Workflow

```bash
# 1. Make your code changes
vim src/main.js

# 2. Format and fix
npm run format
npm run lint:fix

# 3. Verify everything is clean
npm run lint
npm run format:check

# 4. Commit (pre-commit hook will run automatically if configured)
git add .
git commit -m "feat: add new feature"
```

---

**Pro Tip**: Set up your IDE to format on save, and you'll never need to run these commands manually! 🚀
