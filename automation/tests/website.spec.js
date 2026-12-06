
const { test, expect } = require('@playwright/test');

async function openHomepage(page) {
  await page.goto('/', {
    waitUntil: 'domcontentloaded',
    timeout: 60000
  });

  await expect(page.locator('body')).toContainText(/Shady Meadows/i);
}

test('AUTO_001 - homepage loads and primary navigation is visible', async ({ page }) => {
  await openHomepage(page);

  await expect(
    page.getByRole('link', { name: /Rooms/i }).first()
  ).toBeVisible();
});

test('AUTO_002 - room cards are displayed', async ({ page }) => {
  await openHomepage(page);

  await expect(page.getByText('Single', { exact: true }).first()).toBeVisible();
  await expect(page.getByText('Double', { exact: true }).first()).toBeVisible();
  await expect(page.getByText('Suite', { exact: true }).first()).toBeVisible();
});

test('AUTO_003 - reversed dates must not produce negative booking totals', async ({ page }) => {
  await openHomepage(page);

  const dateInputs = page.locator('input[type="text"]');
  const count = await dateInputs.count();

  test.skip(
    count < 2,
    'Date input controls not found; inspect current DOM and update stable locators.'
  );

  await dateInputs.nth(0).fill('08/12/2026');
  await dateInputs.nth(1).fill('06/12/2026');

  await page.getByRole('button', { name: /check availability/i }).click();

  await expect(page.getByText(/-£|£-\d|negative/i)).toHaveCount(0);
});
