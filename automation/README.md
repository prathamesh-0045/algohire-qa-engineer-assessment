# Playwright Automation (Bonus)

## Overview
This folder contains Playwright UI automation tests for the Shady Meadows B&B practice website.

## Setup

Run these commands from the `automation` folder:

```bash
npm install
npx playwright install chromium
```

## Configuration

The default practice website is:

```text
https://automationintesting.online
```

Set `BASE_URL` to override the practice site when required.

## Run Tests

```bash
npm test
```

## View HTML Report

```bash
npx playwright show-report results/html
```

## Automated Checks

Three candidate checks are included:

1. **AUTO_001 – Homepage and navigation:** Verifies the homepage loads and primary navigation is visible.
2. **AUTO_002 – Room listings:** Verifies that Single, Double, and Suite room listings are displayed.
3. **AUTO_003 – Reversed dates:** Checks that reversed booking dates do not produce negative booking totals.
The third test executed successfully in the latest local run. It checks that reversed booking dates do not produce a negative booking total; it does not prove that all invalid date ranges are rejected.

## Execution Evidence

The actual Playwright execution report and screenshot are included in the project evidence folder.

```text
evidence/
└── automation/
    └── playwright-test-results.png
```

## Latest Execution Result

The captured local Playwright report showed:

- Total tests: 3
- Passed: 3
- Failed: 0
- Skipped: 0

Results should be regenerated whenever the tests or environment change. Do not report a test as passed unless the corresponding local execution succeeds.

## Notes

- Run the tests locally before submission.
- Preserve the actual Playwright report and execution evidence.
- Do not describe candidate tests as verified until they have executed successfully.
