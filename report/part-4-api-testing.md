# Part 4 — API Testing

The Postman collection is provided at `api/collection.json` with 15 requests and a sanitized environment template at `api/environment.example.json`. The collection uses collection variables `bookingId` and `token`; run the chained requests in order and inspect the Tests tab after each request. The create/read/update/partial-update/delete/verify-delete sequence is the intended dependent flow.

## Coverage
Health check; list booking IDs; create booking; read by ID; search by guest name; generate valid token; full update; verify update; partial update; verify partial update; invalid booking ID; invalid auth credentials; date-range filter; delete created booking; verify deleted booking.

## Authentication notes
Restful Booker token generation uses `POST /auth` with username/password JSON and returns a token when credentials are accepted. Protected booking mutations use the token in a cookie (`Cookie: token=<token>`). A missing, malformed or invalid token should be tested separately and the response captured; do not infer behaviour from a single failed request because incorrect header format can produce a misleading 403. The supplied collection has a blank token variable; it must be generated at run time. Never export a live token.

## Documentation comparison and evidence gaps
The assessment asks for at least three API-vs-documentation differences with request and response evidence, plus one browser request replayed/varied in Postman. The existing notes and screenshots do not establish three precise, independently verified documentation mismatches. Therefore this section intentionally does not invent them: capture the relevant API-doc endpoint/expected schema, exact request and actual response, then add three confirmed comparisons before submission. Likewise, attach a DevTools request/response export for the website-to-API comparison; the separate SQL dataset is not the live application's database.

## Execution evidence
A Postman Collection Runner screenshot set is included in `evidence/api/`. The captured run summary reports **25 assertions passed, 0 failed, 0 skipped, and 0 errors**, with a displayed average response time of **263 ms** for one iteration. The run covers the 15 requests listed above, including create/read/update/partial-update/delete and post-delete verification. Individual screenshots are indexed in `evidence/api/README.md`.

This is evidence of the captured collection run only; it does not close the documentation-comparison evidence gap described above. Review screenshots for sensitive data before external sharing. Do not export or share live tokens/cookies.