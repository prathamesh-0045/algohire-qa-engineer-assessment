
const { defineConfig } = require('@playwright/test');

module.exports = defineConfig({
  testDir: './tests',
  timeout: 60000,
  expect: {
    timeout: 15000,
  },
  use: {
    baseURL: process.env.BASE_URL || 'https://automationintesting.online',
    browserName: 'chromium',
    headless: true,
    navigationTimeout: 60000,
    actionTimeout: 15000,
  },
  reporter: [
    ['list'],
    ['html', { outputFolder: 'results/html', open: 'never' }],
  ],
});
