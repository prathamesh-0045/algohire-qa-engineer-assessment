# Part 1 — Product Understanding

## Product brief
Shady Meadows B&B is a public accommodation website that lets prospective guests browse rooms, check availability, reserve a room and contact the property. An owner/administrator uses a protected admin area to manage operational information such as rooms, bookings and guest messages. The connected Restful Booker API exposes booking operations, while the assessment's PostgreSQL dataset is a separate fictional data exercise rather than the live website database.

## User types and goals
1. **Prospective guest:** compare room types, facilities and nightly prices; find dates; complete a booking; receive confirmation.
2. **Returning guest:** retrieve or discuss an existing booking, ask questions, and request changes or cancellation through the supported business process.
3. **Owner / administrator:** sign in, manage rooms and booking records, review guest messages, and keep public availability accurate.
4. **Support/operations staff (assumption):** answer enquiries and resolve booking discrepancies between the public site and back-office records.

## Core flows
- **Browse:** homepage → Rooms → room details → facilities/price → availability.
- **Book:** select check-in/check-out → choose room → enter guest details → review price summary → reserve → confirmation.
- **Contact:** Contact section → enter name/email/phone/subject/message → submit → receive success or validation feedback.
- **Admin:** Admin link → authentication → dashboard → manage room/booking/message state → verify public-facing availability and records. Admin capabilities beyond the login screen should be confirmed in an authenticated session; no credential guessing was performed.

## Top five business risks (ranked)
1. **Incorrect/overlapping booking acceptance (Critical):** can cause double booking, refunds and loss of trust.
2. **Wrong dates or price calculation (High):** guests may be charged incorrectly or receive invalid stays.
3. **Booking confirmation/state mismatch (High):** guest and staff may see conflicting booking status.
4. **Contact/message loss (Medium):** enquiries and service requests may go unanswered.
5. **Navigation, accessibility or content defects (Medium):** guests may fail to discover room details or complete a booking.

## Assumptions and product-owner questions
- Assumption: a stay must have checkout later than check-in and is charged by nights.
- Assumption: a room cannot have overlapping confirmed stays; checkout morning frees the room that day.
- Assumption: displayed totals include clearly itemised cleaning/service fees.
- Questions: Are same-day stays supported? What is the official past-date policy? Are social links expected to open external profiles? What is the intended behaviour when an API dependency is unavailable? What admin roles and permissions exist? How are cancellations, refunds, taxes and accessibility requirements defined?