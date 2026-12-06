# Algohire QA Engineer Take-home — Consolidated Working Submission

This repository contains a consolidated working pack based on the 8-page assessment brief and the website/API/SQL observations discussed during testing.

## Contents
- `report/assessment-report.pdf` and Markdown source: Parts 1, 2, 4, 6 and 7.
- `test-cases/test-cases.xlsx`: 35 website test cases and layer coverage; first 8 automation candidates highlighted.
- `api/collection.json`: 15-request Postman collection; `environment.example.json` has blank secrets.
- `sql/queries.sql`: PostgreSQL schema, supplied fictional data, required queries and data audits.
- `evidence/website/`: screenshots copied from the prior evidence archive and additional Part 6 screenshots.
- `evidence/api/`, `evidence/database/`: reserved for sanitized Postman run exports and SQL result captures.
- `automation/`: Playwright starter tests and README.

## Environment
Website: https://automationintesting.online/ (Shady Meadows B&B)
API: https://restful-booker.herokuapp.com/ (documentation: `/apidoc/index.html`)
SQL: PostgreSQL, using the fictional dataset supplied in the assessment.
Browser/OS/device: Chrome on Windows desktop is visible in supplied captures; record exact browser version, OS build and device from the test machine before submitting.

## Important verification gaps — do not submit as complete until resolved
1. Part 2 requires three actual time-boxed sessions of 45–60 minutes. The report captures notes from prior exploration; add accurate dates, durations and exact environment details.
2. Part 4 requires three API-vs-documentation differences with exact request/response evidence and one website request replayed/varied in Postman. These are explicitly marked as evidence gaps; do not invent them.
3. Part 5 needs captured query outputs and two API attempts to recreate data problems. The SQL script is included, but add actual PostgreSQL outputs and API request/response evidence.
4. Part 6 requires at least 8 real evidence-backed issues, including at least 2 API and 1 data issue. Candidate reports are marked with their confirmation status; re-test and retain only confirmed defects.
5. Bonus automation: Three Playwright tests were executed locally.
   The latest captured run showed 3 passed, 0 failed and 0 skipped.
   The screenshot is stored at `evidence/automation/playwright-test-results.png`.
   The reversed-date test checks for negative totals; it does not prove
   that all invalid date ranges are rejected.
6. The screenshot archive may contain unrelated or redundant captures. Keep only images that directly support a named test/bug ID and redact any personal data or secrets.

## Run automation
```bash
cd automation
npm install
npx playwright install chromium
npm test
```

## AI use disclosure (complete and truthful)
AI assistance was used to organise test notes, draft documentation and generate starter test assets. The tester must independently reproduce every reported issue, validate expected behaviour against the assessment/product/API documentation, inspect SQL outputs, and be prepared to explain each test and assertion.

## Submission safety
Use fictional guest data only. Remove tokens, cookies, passwords and personal data. Run the repository and video links in a private browser window before submission. Do not push after the assessment deadline.

## Final completion tracker
Read `FINAL_COMPLETION_TRACKER.md` before submission. It identifies which deliverables exist and which still require actual execution/evidence. This pack is a working submission, not a fully verified final submission.


## Additional evidence
- `evidence/bug-reports/BUG-012/`: screenshots for the provisional homepage room-listing display finding.
- `report/BUG-012_Room_Listings_Not_Displayed.pdf`: one-page bug report addendum.
- `evidence/automation/playwright-test-results.png`: screenshot of the latest passing Playwright run.