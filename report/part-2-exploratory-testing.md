# Part 2 — Exploratory Testing

**Environment to record at execution:** Chrome on Windows desktop was used in the supplied browser screenshots. Fill the exact Chrome version, Windows version/build, device model (or “desktop PC”), and local test date/time from the tester's machine before submission; these exact values are not reliably visible in every capture and are intentionally not invented.

## Session 1 — Guest booking journey (45–60 minutes)
- **Charter:** Explore room discovery, availability, pricing, date boundaries and reservation completion.
- **Heuristics:** boundary-value analysis, state-transition testing, consistency, SFDIPOT (Structure, Function, Data, Interfaces, Platform, Operations, Time).
- **Activities:** browse Single/Double/Suite; compare displayed prices and facilities; test valid future dates; try same-day and reversed dates; inspect booking summary and confirmation.
- **Observed:** room cards displayed Single £100, Double £150 and Suite £225 per night in the captured session. A reversed range (check-in 08/12/2026, checkout 06/12/2026) produced a negative two-night calculation (Double £150 × -2 plus fees, total -£260) and then a failed/loading reservation transition. A separate valid control booking confirmation showed 08/12/2026–10/12/2026.
- **Surprise / questions:** invalid date range was not rejected before price calculation; does the server accept this state, or does the later reservation call fail? A same-day date range also returned room cards in a previous observation; confirm whether day-use is supported.
- **Coverage / skipped:** covered public browsing, search, room detail, price and confirmation; did not attempt repeated booking spam, payment, or admin changes in this session.

## Session 2 — Admin and public-site interaction (45–60 minutes)
- **Charter:** Explore access boundaries and visible behaviour around the admin area and footer/navigation.
- **Heuristics:** role-based testing, consistency, error guessing, tours.
- **Activities:** open Admin; submit deliberately invalid fictional credentials; inspect public navigation, footer policy and social icons.
- **Observed:** invalid admin credentials displayed “Invalid credentials”; no authenticated access was obtained and no credential guessing was attempted. Previous observations indicated Facebook/Instagram/X footer icons routed to the homepage; repeat each icon and capture its exact destination before confirming a defect. Amenities navigation also appeared to update the hash without clearly reaching a visible amenities section; repeat and verify full-page target.
- **Surprise / questions:** are social links intentionally placeholders? Which admin roles and successful workflows are in scope?
- **Coverage / skipped:** tested unauthenticated boundary and public links; skipped all privileged data changes because no authorized credentials were supplied.

## Session 3 — API and UI/API consistency (45–60 minutes)
- **Charter:** Observe browser network activity for a booking action, then compare API contract and responses using a low-volume Postman flow.
- **Heuristics:** interface consistency, state transition, data integrity, error guessing.
- **Activities:** use browser DevTools Network while searching/booking; record request URL/method/status/payload and compare visible dates/price/confirmation; separately run Restful Booker health, create, read, update, partial update, delete and verify-delete requests.
- **Observed:** the Postman collection contains 15 requests and variables for token/booking ID. User-reported execution of the chained CRUD flow included create/read/update/delete and post-delete 404 verification. Exact request/response exports should be attached from the user's Postman run; this report does not claim that every collection request has been independently re-executed in this build.
- **Surprise / questions:** verify whether the live UI request sends dates and totals consistently and whether invalid date ranges are accepted by the API. The SQL exercise is a separately supplied dataset, not a direct database connection to the live site.
- **Coverage / skipped:** functional low-volume requests only; no load, security attack, scraping or destructive API calls beyond deleting the test booking created by the flow.

## Session summary
Exploration prioritised booking state and price correctness, then access/navigation, then API/data consistency. Candidate findings remain marked as candidates where exact evidence or repeatability is not sufficient. All test data must be fictional.