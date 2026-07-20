import { defineConfig, devices } from '@playwright/test';

const configuredBaseUrl = process.env.PLAYWRIGHT_BASE_URL;

if (!configuredBaseUrl) {
  throw new Error('PLAYWRIGHT_BASE_URL must point to the deployed runtime actor');
}

const baseURL = new URL(configuredBaseUrl);
if (!['http:', 'https:'].includes(baseURL.protocol)) {
  throw new Error('PLAYWRIGHT_BASE_URL must use http or https');
}

export default defineConfig({
  testDir: './tests',
  fullyParallel: false,
  forbidOnly: true,
  retries: 0,
  reporter: 'html',
  use: {
    baseURL: baseURL.toString(),
    trace: 'retain-on-failure'
  },
  projects: [
    {
      name: 'chromium',
      use: { ...devices['Desktop Chrome'] }
    }
  ]
});
