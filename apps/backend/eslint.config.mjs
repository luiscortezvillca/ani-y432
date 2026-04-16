import eslint from '@eslint/js';
import eslintPluginPrettierRecommended from 'eslint-plugin-prettier/recommended';
import globals from 'globals';
import tseslint from 'typescript-eslint';

export default tseslint.config(
  {
    ignores: ['eslint.config.mjs', 'dist/**', 'build/**', 'node_modules/**', 'coverage/**', '*.js', 'src/metadata.ts'],
  },
  eslint.configs.recommended,
  ...tseslint.configs.recommendedTypeChecked,
  eslintPluginPrettierRecommended,
  {
    languageOptions: {
      globals: {
        ...globals.node,
        ...globals.jest,
      },
      ecmaVersion: 'latest',
      sourceType: 'module',
      parserOptions: {
        projectService: true,
        tsconfigRootDir: import.meta.dirname,
      },
    },
  },
  {
    rules: {
      // TypeScript - disable base rules that TypeScript handles better
      'no-unused-vars': 'off',
      'no-undef': 'off',
      'require-await': 'off',
      'no-return-await': 'off',
      'no-throw-literal': 'off',

      // Quotes
      quotes: ['error', 'single', { avoidEscape: true, allowTemplateLiterals: true }],

      // TypeScript ESLint rules
      '@typescript-eslint/no-explicit-any': 'off',
      '@typescript-eslint/no-floating-promises': 'warn',
      '@typescript-eslint/no-unsafe-argument': 'warn',
      '@typescript-eslint/no-unused-vars': [
        'warn',
        {
          argsIgnorePattern: '^_',
          varsIgnorePattern: '^_',
        },
      ],
      '@typescript-eslint/explicit-function-return-type': 'off',
      '@typescript-eslint/explicit-module-boundary-types': 'off',
      '@typescript-eslint/no-unsafe-assignment': 'warn',
      '@typescript-eslint/no-unsafe-call': 'warn',
      '@typescript-eslint/no-unsafe-member-access': 'warn',
      '@typescript-eslint/no-unsafe-return': 'warn',
      '@typescript-eslint/await-thenable': 'error',
      '@typescript-eslint/no-misused-promises': 'error',
      '@typescript-eslint/require-await': 'warn',
      '@typescript-eslint/no-unnecessary-type-assertion': 'warn',
      '@typescript-eslint/only-throw-error': 'error',
      '@typescript-eslint/return-await': ['error', 'in-try-catch'],

      // Console and debugging
      'no-console': ['error', { allow: ['error', 'warn'] }],
      'no-debugger': 'error',

      // Dead code
      'no-unreachable': 'error',
      'no-unused-expressions': 'warn',
      'no-unused-labels': 'warn',

      // Best practices
      'prefer-const': 'error',
      'no-var': 'error',
      'object-shorthand': 'warn',
      'prefer-arrow-callback': 'warn',
      'prefer-template': 'warn',
      'prefer-destructuring': ['warn', { object: true, array: false }],

      // Async/Await
      'no-async-promise-executor': 'error',

      // Security
      'no-eval': 'error',
      'no-implied-eval': 'error',
      'no-new-wrappers': 'error',

      // Clean code
      eqeqeq: ['error', 'always'],
      curly: ['error', 'all'],
      'no-else-return': 'warn',

      // Imports
      'no-duplicate-imports': 'error',
      'sort-imports': [
        'warn',
        {
          ignoreCase: true,
          ignoreDeclarationSort: true,
          ignoreMemberSort: false,
        },
      ],

      // File formatting
      'eol-last': ['error', 'always'],
    },
  },
);
