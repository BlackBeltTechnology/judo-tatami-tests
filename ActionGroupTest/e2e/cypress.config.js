require("dotenv").config()
const { defineConfig } = require("cypress");

module.exports = defineConfig({
  viewportWidth: 1920,
  viewportHeight: 1080,
  e2e: {
    video: false,
    baseUrl: process.env.APPLICATION_ROOT || 'https://tatami-tests.judo.technology/ActionGroupTest_react/actiongrouptest__god',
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
