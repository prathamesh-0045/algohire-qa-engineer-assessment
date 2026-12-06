# Final Completion Tracker — Algohire QA Engineer Assessment

Prepared from the current consolidated pack and the tester's observations/screenshots available in this conversation. This tracker deliberately distinguishes documented observations from work that still requires execution by the tester.

## Deliverables present

| Assessment part | Artifact | Current state |
|---|---|---|
| Part 1 — Product understanding | `report/part-1-product-understanding.md` | Draft prepared; review for accuracy |
| Part 2 — Exploratory testing | `report/part-2-exploratory-testing.md` | Session notes drafted; exact dates and actual elapsed times incomplete |
| Part 3 — Test cases | `test-cases/test-cases.xlsx` | 35 test cases present; review expected/actual results before submission |
| Part 4 — API testing | `api/collection.json`, `report/part-4-api-testing.md` | 15 requests present; assessment-required documentation comparisons and evidence exports remain |
| Part 5 — SQL | `sql/queries.sql` | Query script present; execute in PostgreSQL and save actual output screenshots/export |
| Part 6 — Bug reports | `report/part-6-bug-reports.md` | Candidate reports and evidence references present; confirmation/mapping incomplete |
| Part 7 — Test strategy | `report/part-7-test-strategy.md` | Draft prepared; review against assessment brief |
| Bonus automation | `automation/` | Starter project present; execution result not yet recorded |
| Walkthrough video | — | Not present; must be recorded by tester if required/desired |

## Confirmed observations vs candidates

### Strongest website finding to recheck and retain if reproducible
**BUG-009 — Invalid date range creates a negative booking total and proceeds into an error/loading state.** Supplied evidence shows check-in 08/12/2026 and checkout 06/12/2026, a displayed -2-night calculation, a negative total, and subsequent page-load/loading behaviour. The valid 08/12/2026–10/12/2026 confirmation is a positive control, not a defect. Re-run once in the public practice environment and retain only if reproduced.

### Other website candidates
- **BUG-005 — Same-day check-in/check-out returns rooms:** previously observed for 07/12/2026–07/12/2026. Re-run; confirm whether day-use is supported before filing.
- **BUG-003 — Checkout before check-in returns rooms:** prior notes reported 09/12/2026–08/12/2026 returned rooms. Re-run; do not conflate this with the more specific negative-price flow in BUG-009.
- **BUG-004 — Past dates appear accepted:** previously observed for 03/12/2026–05/12/2026. Confirm intended product rule and re-run.
- **BUG-010 — Social footer icons lead to homepage:** tester reported Facebook, Instagram and X/Twitter redirect to homepage. Existing screenshot proves only the footer/icon entry state; capture each click destination URL before marking confirmed.
- **Amenities navigation:** hash changed to `/#amenities` but visible target was not located. Candidate only; recheck full page and target element.

### API/data candidates
- Invalid room ID HTTP 500 and intermittent HTTP 500 on valid room endpoint are candidates only. Need fresh low-volume repeat with exact method, URL, response and API contract reference.
- SQL audit anomalies must be split into individual data findings, each with query text and exact returned rows. The supplied script alone is not evidence that an application defect exists.
- Do not claim the minimum of eight evidence-backed bugs is satisfied until at least eight distinct findings are reproduced, supported by exact evidence, and include the required API/data categories.

## Part 2 — actual session details still required

The notes describe three 45–60 minute charters. Exact dates and actual durations for all three sessions are not established in the available material. Do not invent them. Fill this table from your own testing notes before submission:

| Session | Actual date | Actual duration | Charter |
|---|---|---:|---|
| 1 | __________________ | ______ min | Guest booking journey |
| 2 | __________________ | ______ min | Admin and public-site interaction |
| 3 | __________________ | ______ min | API and UI/API consistency |

Environment: browser name/version, OS version/build, device and timezone must be read from the actual test machine. Current screenshots show a Windows desktop browser but do not reliably establish exact versions/builds.

## Final execution checklist

1. Re-run every candidate bug and capture before/after screenshots with URL visible.
2. Redact guest names, emails, phone numbers, cookies, tokens and passwords.
3. Complete Part 2 with actual session dates/durations and exact environment.
4. Export Postman collection run results; verify all requests and add the required API-documentation differences with exact request/response evidence.
5. Execute the SQL file in the assessment PostgreSQL fiddle; save query outputs. Complete the two API attempts required by Part 5 and save responses.
6. Run automation using `cd automation`, `npm install`, `npx playwright install chromium`, `npm test`; save actual terminal output. Fix failing selectors/assertions rather than marking tests passed.
7. Record the walkthrough video only after the final tests are verified.
8. Open every final file and link once before sending the submission.

## Accuracy and integrity note

This is a working submission pack, not a claim that all assessment criteria have been fully executed. No missing test execution, session time, API response, SQL output, bug reproduction or video has been fabricated.


## Added finding — BUG-012

A new provisional website finding has been added: the homepage “Our Rooms” section appears blank in the screenshots supplied on 6 December 2026. Evidence is stored under `evidence/bug-reports/BUG-012/` and the report addendum is appended to `report/assessment-report.pdf`. Re-test after page load before treating this as confirmed.
