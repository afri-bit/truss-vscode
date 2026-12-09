import { defineConfig } from '@vscode/test-cli';

// Optional: set VSCODE_TEST_FILES to a glob (e.g. out/test/integration/**/*.test.js) for integration-only runs.
const files = process.env.VSCODE_TEST_FILES ?? 'out/test/integration/**/*.test.js';

const ci = process.env.CI === 'true';

/**
 * Integration tests run inside a real VS Code host. Unit tests use Mocha directly
 * (npm run test:unit) and do not load this file.
 */
export default defineConfig({
  files,
  ...(ci && {
    launchArgs: ['--disable-extensions', '--disable-gpu', '--disable-dev-shm-usage'],
    mocha: {
      timeout: 120_000,
    },
    download: {
      timeout: 600_000,
    },
  }),
});
