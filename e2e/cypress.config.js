const { defineConfig } = require("cypress");

module.exports = defineConfig({
  viewportWidth: 1920,
  viewportHeight: 1080,
  e2e: {
    baseUrl: 'https://tatami-tests.judo.technology/ActionGroupTest_react/actiongrouptest__god',
    setupNodeEvents(on, config) {
      // implement node event listeners here
    },
  },
});
