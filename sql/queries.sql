-- Algohire QA Engineer Assessment - Part 5: SQL Data Verification
-- PostgreSQL | Assessment reference time: 2026-03-01 00:00
-- This is fictional assessment data, not a production database.
-- Run the setup section first, then execute each query separately to capture outputs.

-- =========================================================
-- 1. SCHEMA AND ASSESSMENT DATA (provided by the assessment)
-- =========================================================
DROP TABLE IF EXISTS messages, payments, bookings, guests, rooms CASCADE;

CREATE TABLE rooms (
    id INT PRIMARY KEY,
    room_number TEXT,
    room_type TEXT,
    beds INT,
    price_per_night INT,
    accessible BOOLEAN
);

CREATE TABLE guests (
    id INT PRIMARY KEY,
    firstname TEXT,
    lastname TEXT,
    email TEXT,
    phone TEXT,
    created_at DATE
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    room_id INT,
    guest_id INT,
    checkin DATE,
    checkout DATE,
    totalprice INT,
    depositpaid BOOLEAN,
    status TEXT,
    created_at TIMESTAMP
);

CREATE TABLE payments (
    id INT PRIMARY KEY,
    booking_id INT,
    amount INT,
    kind TEXT,
    status TEXT,
    paid_at TIMESTAMP
);

CREATE TABLE messages (
    id INT PRIMARY KEY,
    guest_id INT,
    subject TEXT,
    created_at TIMESTAMP,
    is_read BOOLEAN
);

INSERT INTO rooms VALUES
(1,'101','Single',1,2500,FALSE),
(2,'102','Double',2,4000,TRUE),
(3,'103','Twin',2,3800,FALSE),
(4,'201','Family',4,6500,TRUE),
(5,'202','Suite',2,NULL,FALSE),
(6,'101','Double',2,4000,FALSE),
(7,'203','Single',1,0,FALSE);

INSERT INTO guests VALUES
(1,'Rahul','Verma','rahul.verma@example.com','9800000001','2026-01-04'),
(2,'Meera','Nair','meera.nair@example.com','9800000002','2026-01-09'),
(3,'Arjun','Mehta','arjun.mehta@example.com',NULL,'2026-01-15'),
(4,'Rahul','Verma','Rahul.Verma@example.com','9800000001','2026-01-20'),
(5,'Fatima','Khan','fatima.khanexample.com','9800000005','2026-02-01'),
(6,'Daniel','Joseph','daniel.joseph@example.com','9800000006','2026-02-11'),
(7,'Priya','Iyer','priya.iyer@example.com','9800000007','2026-02-14'),
(8,'Sameer','Ali','sameer.ali@example.com','9800000008','2026-02-25');

INSERT INTO bookings VALUES
(1,1,1,'2026-03-10','2026-03-14',10000,TRUE,'confirmed','2026-02-01 10:00'),
(2,1,2,'2026-03-12','2026-03-15',7500,TRUE,'confirmed','2026-02-03 11:30'),
(3,2,3,'2026-03-05','2026-03-03',8000,FALSE,'confirmed','2026-02-04 09:15'),
(4,3,4,'2026-03-20','2026-03-20',3800,FALSE,'confirmed','2026-02-06 16:00'),
(5,4,6,'2026-02-10','2026-02-13',19500,TRUE,'confirmed','2026-02-20 12:00'),
(6,9,7,'2026-03-08','2026-03-09',2500,TRUE,'confirmed','2026-02-15 08:45'),
(7,2,42,'2026-03-18','2026-03-21',12000,TRUE,'confirmed','2026-02-16 14:20'),
(8,4,2,'2026-03-25','2026-03-28',21000,TRUE,'Confirmed','2026-02-18 19:05'),
(9,3,8,'2026-03-12','2026-03-14',7600,TRUE,'cancelled','2026-02-22 07:40'),
(10,2,1,'2026-04-02','2026-04-04',8000,FALSE,'confirmed','2026-02-26 21:10'),
(11,6,6,'2026-03-12','2026-03-13',4000,TRUE,'confirmed','2026-02-27 10:00');

INSERT INTO payments VALUES
(1,1,10000,'charge','captured','2026-02-01 10:02'),
(2,2,7500,'charge','captured','2026-02-03 11:31'),
(3,2,7500,'charge','captured','2026-02-03 11:31'),
(4,5,19500,'charge','captured','2026-02-20 12:01'),
(5,8,25000,'charge','captured','2026-02-18 19:06'),
(6,9,7600,'charge','captured','2026-02-22 07:41'),
(7,15,4000,'charge','captured','2026-02-24 13:00'),
(8,11,4000,'charge','failed','2026-02-27 10:01'),
(9,6,2500,'charge','captured','2026-02-15 08:40');

INSERT INTO messages VALUES
(1,2,'Late check-in','2026-02-03 12:00',TRUE),
(2,1,'Parking','2026-02-02 09:00',FALSE),
(3,99,'Refund request','2026-02-23 18:30',FALSE),
(4,8,'Cancellation','2026-02-22 07:45',TRUE);

-- =========================================================
-- 2. REQUIRED QUERIES
-- =========================================================

-- Q1. Every room with count and total value of confirmed bookings; retain rooms with zero.
SELECT r.id, r.room_number, r.room_type,
       COUNT(b.id) AS confirmed_booking_count,
       COALESCE(SUM(b.totalprice), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b
  ON b.room_id = r.id
 AND LOWER(b.status) = 'confirmed'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;

-- Q2. Guests with more than one booking (GROUP BY and HAVING).
SELECT g.id, g.firstname, g.lastname, COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON b.guest_id = g.id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY g.id;

-- Q3. Rooms available for every night from Mar 12 through the morning of Mar 14.
-- Checkout on Mar 14 frees the room that day. Overlap rule: checkin < Mar 14 AND checkout > Mar 12.
SELECT r.id, r.room_number, r.room_type
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;

-- Q4. Nights booked per room in March 2026; count only confirmed stays.
-- Clip each stay to March 1–April 1 and sum the number of overlapping nights.
SELECT r.id, r.room_number, r.room_type,
       COALESCE(SUM(
           GREATEST(
               0,
               LEAST(b.checkout, DATE '2026-04-01')
               - GREATEST(b.checkin, DATE '2026-03-01')
           )
       ), 0) AS march_nights_booked
FROM rooms r
LEFT JOIN bookings b
  ON b.room_id = r.id
 AND LOWER(b.status) = 'confirmed'
 AND b.checkin < DATE '2026-04-01'
 AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;

-- =========================================================
-- 3. DATA AUDIT QUERIES
-- Run each query separately and save its result as evidence.
-- Each comment names the likely application defect and prevention.
-- =========================================================

-- A1. Invalid/non-positive room prices or missing prices.
-- Likely bug: room creation/update accepted a missing or zero price.
-- Prevention: price_per_night INT NOT NULL CHECK (price_per_night > 0).
SELECT id, room_number, room_type, price_per_night
FROM rooms
WHERE price_per_night IS NULL OR price_per_night <= 0
ORDER BY id;

-- A2. Duplicate room numbers.
-- Likely bug: room number uniqueness was not checked.
-- Prevention: UNIQUE (room_number).
SELECT room_number, COUNT(*) AS occurrences, ARRAY_AGG(id ORDER BY id) AS room_ids
FROM rooms
GROUP BY room_number
HAVING COUNT(*) > 1;

-- A3. Invalid stay dates (checkout before checkin or same-day zero-night stay).
-- Likely bug: booking date validation missing.
-- Prevention: CHECK (checkout > checkin).
SELECT id, room_id, guest_id, checkin, checkout
FROM bookings
WHERE checkout <= checkin
ORDER BY id;

-- A4. Confirmed bookings that overlap for the same room.
-- Half-open date intervals allow a checkout and next check-in on the same day.
-- Likely bug: availability check is missing or not transaction-safe.
-- Prevention: PostgreSQL EXCLUDE constraint on a daterange for confirmed bookings,
-- or an equivalent transactional overlap check.
SELECT b1.room_id, b1.id AS booking_1, b2.id AS booking_2,
       b1.checkin AS booking_1_checkin, b1.checkout AS booking_1_checkout,
       b2.checkin AS booking_2_checkin, b2.checkout AS booking_2_checkout
FROM bookings b1
JOIN bookings b2
  ON b1.room_id = b2.room_id
 AND b1.id < b2.id
 AND LOWER(b1.status) = 'confirmed'
 AND LOWER(b2.status) = 'confirmed'
 AND b1.checkin < b2.checkout
 AND b2.checkin < b1.checkout
ORDER BY b1.room_id, b1.id, b2.id;

-- A5. Bookings referring to a missing room.
-- Likely bug: booking accepted an invalid room_id.
-- Prevention: FOREIGN KEY (room_id) REFERENCES rooms(id).
SELECT b.id, b.room_id
FROM bookings b
LEFT JOIN rooms r ON r.id = b.room_id
WHERE r.id IS NULL;

-- A6. Bookings referring to a missing guest.
-- Likely bug: booking accepted an invalid guest_id.
-- Prevention: FOREIGN KEY (guest_id) REFERENCES guests(id).
SELECT b.id, b.guest_id
FROM bookings b
LEFT JOIN guests g ON g.id = b.guest_id
WHERE g.id IS NULL;

-- A7. Emails with a basic malformed format or missing @ / dot after @.
-- Likely bug: guest email validation is absent or too permissive.
-- Prevention: NOT NULL plus application-level validation; CHECK can enforce a basic pattern.
SELECT id, email
FROM guests
WHERE email IS NULL
   OR email !~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
ORDER BY id;

-- A8. Duplicate guest email addresses ignoring case.
-- Likely bug: duplicate account/guest records were allowed.
-- Prevention: UNIQUE (LOWER(email)) using a unique expression index.
SELECT LOWER(email) AS normalized_email,
       COUNT(*) AS occurrences,
       ARRAY_AGG(id ORDER BY id) AS guest_ids
FROM guests
WHERE email IS NOT NULL
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;

-- A9. Missing guest phone numbers.
-- Likely bug: required contact field was not enforced (only if phone is a business requirement).
-- Prevention: phone TEXT NOT NULL and a format CHECK if the product requires it.
SELECT id, firstname, lastname
FROM guests
WHERE phone IS NULL OR BTRIM(phone) = ''
ORDER BY id;

-- A10. Booking statuses outside the expected canonical set.
-- Likely bug: inconsistent casing or unsupported status values.
-- Prevention: CHECK (status IN ('confirmed','cancelled','pending')) and normalize on write.
SELECT id, status
FROM bookings
WHERE status NOT IN ('confirmed','cancelled','pending')
   OR status <> LOWER(status)
ORDER BY id;

-- A11. Captured payments referring to a missing booking.
-- Likely bug: payment was recorded with an invalid booking_id.
-- Prevention: FOREIGN KEY (booking_id) REFERENCES bookings(id).
SELECT p.id, p.booking_id, p.amount, p.status
FROM payments p
LEFT JOIN bookings b ON b.id = p.booking_id
WHERE b.id IS NULL;

-- A12. Multiple captured charges for the same booking with identical amount/time.
-- Likely bug: payment retry was not idempotent and charged twice.
-- Prevention: idempotency key with a UNIQUE constraint; business rule to prevent duplicate captured charge.
SELECT booking_id, amount, paid_at, COUNT(*) AS duplicate_count,
       ARRAY_AGG(id ORDER BY id) AS payment_ids
FROM payments
WHERE status = 'captured' AND kind = 'charge'
GROUP BY booking_id, amount, paid_at
HAVING COUNT(*) > 1;

-- A13. Captured payment total differs from booking totalprice.
-- Likely bug: payment amount and booking amount were not reconciled.
-- Prevention: transactional payment reconciliation and validated amount rules.
SELECT b.id AS booking_id, b.totalprice,
       COALESCE(SUM(p.amount) FILTER (WHERE p.status = 'captured'), 0) AS captured_total
FROM bookings b
LEFT JOIN payments p ON p.booking_id = b.id
GROUP BY b.id, b.totalprice
HAVING COALESCE(SUM(p.amount) FILTER (WHERE p.status = 'captured'), 0) <> b.totalprice
ORDER BY b.id;

-- A14. Cancelled bookings with a captured payment.
-- Likely bug: cancellation/refund workflow did not reconcile payment state.
-- Prevention: transactional cancellation/refund workflow and payment-state constraints.
SELECT b.id AS booking_id, b.status AS booking_status,
       p.id AS payment_id, p.amount, p.status AS payment_status
FROM bookings b
JOIN payments p ON p.booking_id = b.id
WHERE LOWER(b.status) = 'cancelled'
  AND p.status = 'captured'
ORDER BY b.id, p.id;

-- A15. Messages referring to a missing guest.
-- Likely bug: message accepted an invalid guest_id.
-- Prevention: FOREIGN KEY (guest_id) REFERENCES guests(id).
SELECT m.id, m.guest_id, m.subject
FROM messages m
LEFT JOIN guests g ON g.id = m.guest_id
WHERE g.id IS NULL
ORDER BY m.id;

-- A16. Bookings created after the assessment reference time.
-- Likely bug: date/time validation or inconsistent clock handling (investigate; not automatically invalid).
-- Prevention: business rule validation; avoid relying only on a database CHECK with a moving clock.
SELECT id, created_at, checkin, checkout
FROM bookings
WHERE created_at > TIMESTAMP '2026-03-01 00:00:00'
ORDER BY id;

-- =========================================================
-- 4. CONSTRAINT EXAMPLES (illustrative only; do not run on the
-- intentionally dirty seed data until after documenting findings)
-- =========================================================
-- ALTER TABLE rooms
--   ADD CONSTRAINT rooms_price_positive CHECK (price_per_night > 0),
--   ADD CONSTRAINT rooms_room_number_unique UNIQUE (room_number);
-- ALTER TABLE bookings
--   ADD CONSTRAINT bookings_valid_dates CHECK (checkout > checkin),
--   ADD CONSTRAINT bookings_room_fk FOREIGN KEY (room_id) REFERENCES rooms(id),
--   ADD CONSTRAINT bookings_guest_fk FOREIGN KEY (guest_id) REFERENCES guests(id);
-- ALTER TABLE payments
--   ADD CONSTRAINT payments_booking_fk FOREIGN KEY (booking_id) REFERENCES bookings(id);
-- ALTER TABLE messages
--   ADD CONSTRAINT messages_guest_fk FOREIGN KEY (guest_id) REFERENCES guests(id);
-- CREATE UNIQUE INDEX guests_email_unique_ci ON guests (LOWER(email));
--
-- Note: a simple CHECK cannot safely prevent cross-row room-date overlaps.
-- Use an exclusion constraint with a daterange and btree_gist, or enforce
-- availability inside a transaction with appropriate locking.
