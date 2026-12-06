# Part 7 — Test Strategy and Improvements

## Test pyramid and allocation
Use a risk-based pyramid: many unit tests for date validation, pricing, input validation and booking overlap rules; a substantial API layer for booking CRUD, authentication, permissions, response schemas and data consistency; a smaller UI end-to-end layer for guest booking and admin critical journeys; and focused manual exploratory sessions for unusual state changes, accessibility, navigation and failure recovery. Unit/API tests are fast and deterministic; UI tests prove end-to-end integration but are slower and more fragile.

## Smoke suite
1. Homepage and room listings load. 2. Room details show price/facilities. 3. Valid future availability search works. 4. Valid booking reaches confirmation. 5. Contact form accepts valid input and rejects invalid input. 6. API health check responds. 7. API create/read/update/delete flow works with a fresh test booking. 8. Invalid admin credentials are rejected.

## Regression suite
Cover all room types and prices; date boundaries (past, same-day, reversed, leap day, valid multi-night); fee calculations; form required/length/format validation; booking overlap and availability state; API positive/negative/edge/auth cases; navigation and footer destinations; accessibility keyboard/focus/labels; responsive layouts; UI/API state consistency; admin/public consistency where authorized.

## Release checklist
- Critical/high defects fixed or formally accepted. - Smoke and regression suites pass. - Date and price rules validated at UI and API layers. - No overlapping confirmed reservations. - Booking state, confirmation and records agree. - API error responses are controlled and documented. - Accessibility and browser compatibility checks completed. - Test data is fictional and secrets are absent. - Known issues, test evidence and rollback risks are documented.

## Test data and flaky tests
The environment is shared and resets without warning. Create data in each test run, save generated IDs in variables, use unique fictional guest details, keep request volume low, and clean up only test records created by the run where permitted. Do not rely on hard-coded IDs from previous sessions. Use explicit waits, stable role/label selectors, isolated data and deterministic setup. Retry only known transient infrastructure failures; never use retries to mask a reproducible product defect. Record timestamps, request IDs and response bodies to distinguish environment instability from product behaviour.

## Three quality measures
1. Critical journey pass rate — direct measure of booking readiness. 2. Escaped defect rate — measures how many defects reach production. 3. Regression pass rate — indicates release stability.

## Five prioritised improvements
1. Validate check-in < checkout in UI and server (medium effort/high value). 2. Enforce no-overlap booking rules transactionally in the backend/database (high effort/very high value). 3. Fix or remove placeholder social destinations (low effort/medium value). 4. Standardise API error codes and messages (medium effort/high value). 5. Provide resettable/isolated test data for shared environments (medium effort/high value).