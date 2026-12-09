import typescriptEslint from 'typescript-eslint';

export default [
    { ignores: ['dist/**', 'out/**', 'node_modules/**', '.vscode-test/**'] },
    ...typescriptEslint.configs.recommended,
    {
        files: ['**/*.ts'],
        rules: {
            '@typescript-eslint/naming-convention': [
                'warn',
                { selector: 'import', format: ['camelCase', 'PascalCase'] },
            ],
            '@typescript-eslint/no-explicit-any': 'error',
            curly: 'warn',
            eqeqeq: 'warn',
            'no-throw-literal': 'warn',
            'no-console': 'error',
            semi: 'warn',
        },
    },
];
