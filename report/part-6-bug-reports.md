# Part 6 — Bug Reports with Screenshot Evidence

**Important evidence note:** The screenshots below are copied from the supplied assessment archive with their original filenames. Some are candidate evidence only. A screenshot of a request or output does not by itself prove the expected behaviour; re-run and confirm each candidate before marking it confirmed. Do not submit unverified candidates as real bugs.

**Environment to complete for website issues:** Browser/version, OS, device, test date/time, tested URL. Record actual values from your machine; do not guess.

## BUG-001 — Amenities navigation does not reach a visible amenities section

- **Type:** Website / Functional
- **Status:** Candidate — re-check before submission
- **Severity / Priority:** Medium / P2
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Click Amenities in the site navigation from the homepage. Record the URL before and after, and capture the resulting viewport and full page.

**Actual result**
Previous test notes said the URL changed to `/#amenities` while the homepage hero remained visible and no amenities section could be found.

**Expected result**
A working in-page navigation link should take the visitor to the corresponding visible amenities content. Verify the target exists and is reachable before confirming.

**Evidence**
Website screenshots below are chronology candidates; they are not a conclusive before/after pair for the Amenities link.


**Website home/initial state:** `image(20261204-150555).webp`

![BUG-001 evidence — image(20261204-150555).webp](../evidence/bug-reports/BUG-001/image(20261204-150555).webp)

**Website after navigation/scroll comparison:** `image(20261204-150627).webp`

![BUG-001 evidence — image(20261204-150627).webp](../evidence/bug-reports/BUG-001/image(20261204-150627).webp)

## BUG-002 — Social footer icons navigate to the site homepage

- **Type:** Website / Functional / UX
- **Status:** Needs exact screenshot mapping and repeat test
- **Severity / Priority:** Low / P3
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Click each social icon separately (Facebook, Instagram, X/Twitter). Record the destination URL for each.

**Actual result**
Earlier notes reported that the icons returned to the B&B homepage.

**Expected result**
Each social icon should open its corresponding official social destination or be clearly non-interactive. Confirm actual destinations.

**Evidence**
No screenshot confidently matched in this evidence pass; do not attach unrelated screenshots.

## BUG-003 — Search accepts checkout date earlier than check-in

- **Type:** Website / Functional
- **Status:** Candidate — re-run required
- **Severity / Priority:** Medium / P2
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Select a future check-in date and an earlier checkout date, then run availability search. Capture selected dates and results.

**Actual result**
Earlier notes reported rooms were returned for 09/12/2026–08/12/2026. This is an availability-search observation, not proof that an invalid booking can be completed.

**Expected result**
Checkout must be later than check-in; the UI should block the search or show a clear validation message.

**Evidence**
Need matching screenshot from the archive after visual review.

## BUG-004 — Search appears to allow past dates

- **Type:** Website / Functional
- **Status:** Candidate — re-run required
- **Severity / Priority:** Low / P3
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Search using dates in the past and capture the date values and result state.

**Actual result**
Earlier notes reported rooms were returned for 03/12/2026–05/12/2026.

**Expected result**
For a current booking flow, past check-in dates should be rejected or explicitly handled according to the product rule. Confirm the intended rule before filing.

**Evidence**
Need matching screenshot from the archive after visual review.

## BUG-005 — Search appears to allow same-day check-in and checkout

- **Type:** Website / Functional
- **Status:** Candidate — re-run required
- **Severity / Priority:** Low / P3
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Choose the same date for check-in and checkout and run availability search.

**Actual result**
Earlier notes reported rooms were returned for 07/12/2026–07/12/2026.

**Expected result**
A booking duration should be at least one night, unless the product explicitly supports day-use bookings. Confirm product expectation.

**Evidence**
Need matching screenshot from the archive after visual review.

## BUG-006 — Invalid room identifier may produce HTTP 500

- **Type:** API
- **Status:** Candidate — verify exact request and response
- **Severity / Priority:** Medium / P2
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Send the invalid room identifier request again using the same endpoint and capture method, URL, request headers/body, response status and body.

**Actual result**
Earlier notes reported `GET /api/room/999999` returned HTTP 500.

**Expected result**
An invalid identifier should normally produce a controlled client error such as 404, not an internal server error. Check the API contract before confirming.

**Evidence**
Candidate API screenshots are included below. Confirm which exact screenshot shows the invalid ID and status before citing it as proof.


**API invalid-room request/response candidate:** `image(20261204-213028).webp`

![BUG-006 evidence — image(20261204-213028).webp](../evidence/bug-reports/BUG-006/image(20261204-213028).webp)

**API response comparison candidate:** `image(20261204-213210).webp`

![BUG-006 evidence — image(20261204-213210).webp](../evidence/bug-reports/BUG-006/image(20261204-213210).webp)

**API request/response candidate:** `image(20261204-213416).webp`

![BUG-006 evidence — image(20261204-213416).webp](../evidence/bug-reports/BUG-006/image(20261204-213416).webp)

## BUG-007 — Room endpoint returned intermittent HTTP 500 responses

- **Type:** API / Reliability
- **Status:** Not confirmed — repeat test required
- **Severity / Priority:** Medium / P2
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Send the same valid room request several times at a low rate. Record timestamps, status codes and response bodies.

**Actual result**
Earlier notes recorded both HTTP 500 and HTTP 200 for `GET /api/room/1`; this may be transient or environment-related.

**Expected result**
A valid room request should return a stable successful response. Intermittent failures must be reproducible before filing.

**Evidence**
Candidate repeat-request screenshots are included below; preserve both failing and succeeding responses and timestamps.


**API room endpoint response candidate:** `image(20261204-214259).webp`

![BUG-007 evidence — image(20261204-214259).webp](../evidence/bug-reports/BUG-007/image(20261204-214259).webp)

**API room endpoint repeat candidate:** `image(20261204-214423).webp`

![BUG-007 evidence — image(20261204-214423).webp](../evidence/bug-reports/BUG-007/image(20261204-214423).webp)

**API room endpoint repeat candidate:** `image(20261204-214531).png`

![BUG-007 evidence — image(20261204-214531).png](../evidence/bug-reports/BUG-007/image(20261204-214531).png)

## BUG-008 — Database audit reveals invalid and inconsistent booking data

- **Type:** Data
- **Status:** SQL evidence present; each anomaly needs a separate verified finding
- **Severity / Priority:** High / P1
- **Environment:** Fill in actual environment and timestamp; do not guess.

**Preconditions**
- Use the public practice environment and fictional test data only.

**Steps to reproduce**
Run the relevant audit queries against the supplied fictional dataset. Capture query text and result rows. Identify the exact offending records and the missing constraint.

**Actual result**
SQL screenshots show outputs related to invalid booking dates, duplicate room numbers, missing/zero prices, invalid foreign-key references, malformed/duplicate guest emails and payment inconsistencies. Treat each as a separate data finding only when the query proves it.

**Expected result**
Database constraints should prevent invalid date ranges, duplicate room identifiers, invalid foreign keys, malformed required fields and inconsistent payment states as appropriate to the schema.

**Evidence**
SQL screenshots included below. Cite the exact query and rows in the final bug report; do not bundle unrelated anomalies into one vague defect.


**SQL data setup/query outputs:** `image(20261205-120127).webp`

![BUG-008 evidence — image(20261205-120127).webp](../evidence/bug-reports/BUG-008/image(20261205-120127).webp)

**SQL audit query outputs:** `image(20261205-120146).webp`

![BUG-008 evidence — image(20261205-120146).webp](../evidence/bug-reports/BUG-008/image(20261205-120146).webp)

## Submission checklist
- [ ] Re-run each candidate and confirm it is a real issue.
- [ ] Fill actual browser, browser version, OS, device and date/time for every website issue.
- [ ] For API issues, include exact method, URL, request, response status/body and API contract expectation.
- [ ] For data issues, include the SQL query, exact output rows, suspected application cause and preventive constraint.
- [ ] Redact names, emails, phone numbers, cookies, authorization tokens and other secrets from evidence.
- [ ] Keep only confirmed, evidence-backed reports in the final Part 6 submission.


## BUG-009 — Invalid date range is not rejected before reservation

- **Type:** Functional / Booking validation
- **Status:** Reproduced in the supplied screenshots; re-run once before final submission because the public practice environment may reset.
- **Severity / Priority:** High / P1 (provisional): the UI calculates a negative stay duration and negative total, then proceeds into a failed/loading reservation flow.
- **Environment:** Chrome on Windows (as shown in the browser screenshots); record the exact test date/time and browser version in the final report.

**Steps to reproduce**
1. Open the Shady Meadows B&B booking page.
2. Set check-in to 08/12/2026 and check-out to 06/12/2026.
3. Select the Double Room and proceed to the reservation form.
4. Observe the price summary and click Reserve Now.

**Actual result**
The booking flow displays a two-night negative duration and calculates £150 × -2 nights = -£300, with a displayed total of -£260. After proceeding, the browser first showed a page-load error and then the reservation page remained on a loading spinner.

**Expected result**
The application should reject checkout dates earlier than check-in, show a clear validation message, and prevent room reservation or price calculation for an invalid date range. This expectation follows the basic booking rule that checkout must be later than check-in.

**Evidence**
- `evidence/bug-reports/BUG-009/invalid-date-negative-total.webp` — invalid dates and negative price summary.
- `evidence/bug-reports/BUG-009/reserve-page-load-error.webp` — browser page-load error after Reserve Now.
- `evidence/bug-reports/BUG-009/reservation-loading-state.webp` — reservation page stuck on spinner.

**Related positive control**
A separate valid booking for 08/12/2026–10/12/2026 completed and displayed “Booking Confirmed”. This is not a bug; it is retained as positive control evidence at `evidence/positive-tests/TC_BOOKING_VALID_01.webp`.



## BUG-010 — Social footer icons route to the site homepage instead of their social destinations

- **Type:** Website / Functional / Navigation
- **Status:** User-observed; provisional pending a fresh click-through capture of each icon and its destination URL.
- **Severity / Priority:** Low / P3 (provisional).
- **Environment:** Chrome on Windows as shown in the screenshot; record exact browser version and test date/time.

**Steps to reproduce**
1. Scroll to the Shady Meadows B&B footer.
2. Click Facebook, Instagram, and X/Twitter individually.
3. Record the destination URL and whether navigation occurs in the same tab or a new tab.

**Actual result**
The tester reported that clicking the social icons opens the Shady Meadows B&B homepage rather than the corresponding social destination. The attached screenshot shows the footer and the three social icons before clicking; it does not independently prove the post-click destination. Capture a screenshot of the resulting URL for each icon before marking this defect confirmed.

**Expected result**
Each icon should navigate to its corresponding official social profile, or be presented as non-interactive if no destination is configured.

**Evidence**
- `BUG-010_Social_Footer_Links/01_footer_social_icons_entry_state.webp` — footer and social icon entry state only.

## Additional evidence for BUG-009 — invalid checkout date / negative booking total

The following screenshots add context to BUG-009. The contact fields in the negative-total screenshot have been redacted. The valid confirmation is included as a positive control and is not itself a defect.

- `BUG-009_Invalid_Date_Booking/02_invalid_date_search.webp` — search form with check-in 08/12/2026 and checkout 06/12/2026.
- `BUG-009_Invalid_Date_Booking/01_negative_total_redacted.webp` — Double Room reservation screen showing £150 × -2 nights = -£300 and total -£260; personal contact fields redacted.
- `BUG-009_Invalid_Date_Booking/03_reserve_page_load_error.webp` — browser page-load error after attempting to reserve.
- `BUG-009_Invalid_Date_Booking/04_reservation_loading_spinner.webp` — reservation page loading spinner.
- `BUG-009_Invalid_Date_Booking/05_valid_booking_confirmation_control.webp` — successful booking confirmation for 08/12/2026–10/12/2026; positive control only.

**Important:** The negative price and subsequent error/loading state are observed in the screenshots. Re-run once before final submission because the public practice environment may reset. Do not report the positive-control screenshot as a bug.

## Additional negative-test evidence — Admin login rejects invalid credentials (NOT A BUG)

- **Test type:** Negative / Authentication validation
- **Result:** Expected behaviour observed in the supplied screenshot.
- **Test data:** Username `wronguser`; password is masked in the screenshot. Do not record or expose any real password.
- **Actual result:** The admin login page displays **“Invalid credentials”** after the invalid login attempt.
- **Expected result:** Invalid credentials should not authenticate the user, and the application should display a clear rejection message.
- **Assessment:** This screenshot supports a **Passed negative test**, not a defect. Do not include it in the bug count.
- **Evidence file:** `Negative_Admin_Login_Test/01_invalid_admin_credentials_message.webp`


## BUG-012 — Room listings are not displayed in the homepage “Our Rooms” section

- **Type:** Website / Functional / Content rendering
- **Status:** Observed in supplied screenshots; re-test once before final submission
- **Severity / Priority:** Medium / P2 (provisional)
- **Environment:** Windows desktop browser; browser/version and OS build must be recorded from the test machine.
- **URL:** `https://automationintesting.online/`
- **Evidence capture:** 6 December 2026 screenshots supplied by the tester.

**Preconditions**
- Open the public Shady Meadows B&B website.
- Use the homepage and scroll to the “Our Rooms” section.

**Steps to reproduce**
1. Open `https://automationintesting.online/`.
2. Scroll to the “Our Rooms” section.
3. Wait for the page content to finish loading.
4. Inspect the space below the section heading and subtitle, before “Our Location”.

**Actual result**
The supplied screenshot shows the “Our Rooms” heading and subtitle, followed by a large blank area; no room cards, room names, prices, or room details are visible before the “Our Location” section begins. A second supplied screenshot shows the homepage availability form and the same “Our Rooms” heading lower on the page.

**Expected result**
The homepage room section should render the available room cards/details, or show a clear empty-state message if no rooms are available. It should not leave an unexplained blank section.

**Impact**
Visitors may be unable to browse room options, compare room types/prices, or proceed confidently to a room booking.

**Evidence**
- Evidence 1: `evidence/bug-reports/BUG-012/01_our_rooms_section_blank.webp` — heading and subtitle visible; no room cards visible before Location section.
- Evidence 2: `evidence/bug-reports/BUG-012/02_homepage_availability_and_rooms_heading.webp` — homepage availability form and Our Rooms heading.

**Verification note**
Reopen the page in a fresh session, wait for network/content loading, and repeat the scroll. Check whether room cards appear after a delay or after using Check Availability. If the blank section is only an initial/loading state, revise or withdraw this bug. Do not infer that room booking is unavailable: the evidence only supports missing room cards in the captured homepage view.
