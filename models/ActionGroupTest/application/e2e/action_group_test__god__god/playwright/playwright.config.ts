import { defineConfig, devices } from '@playwright/test';

const configuredBaseUrl = process.env.PLAYWRIGHT_BASE_URL;

if (!configuredBaseUrl) {
  throw new Error('PLAYWRIGHT_BASE_URL must point to the deployed actor');
}

const baseURL = new URL(configuredBaseUrl);
if (!['http:', 'https:'].includes(baseURL.protocol)) {
  throw new Error('PLAYWRIGHT_BASE_URL must use http or https');
}

export default defineConfig({
  testDir: './tests',
  fullyParallel: false,
  // The Tatami corpus is data-coupled: every spec mutates the same shared
  // model dataset, so parallel spec files race on row identities and baseline
  // counts. Serialize the run — the per-model datasets are small enough that
  // this costs little while making the suite deterministic.
  workers: 1,
  // Long flows on a large model: many take more than 20 of the default 30 seconds.
  timeout: 60_000,
  forbidOnly: true,
  retries: 0,
  reporter: 'html',
  use: {
    baseURL: baseURL.toString(),
    storageState: process.env.PLAYWRIGHT_STORAGE_STATE,
    ...(process.env.PLAYWRIGHT_EXECUTABLE_PATH
      ? { launchOptions: { executablePath: process.env.PLAYWRIGHT_EXECUTABLE_PATH } }
      : {}),
    locale: 'en-US',
    timezoneId: 'UTC',
    trace: 'retain-on-failure'
  },
  projects: [
    {
      name: 'chromium',
      use: { ...devices['Desktop Chrome'] }
    }
  ]
});
