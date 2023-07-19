require("dotenv").config();
import { defineConfig } from 'cypress';

export default defineConfig({
  viewportWidth: 1920,
  viewportHeight: 1080,
  e2e: {
    video: false,
    baseUrl: process.env.APPLICATION_ROOT || 'http://localhost:5173',
    setupNodeEvents(on, config) {
      // implement node event listeners here
    },
    reporter: 'junit',
    reporterOptions: {
      mochaFile: 'results/actiongrouptest-[hash].xml',
      toConsole: true,
    },
  },
});
