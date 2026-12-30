# Bug log

Write one row per bug you fixed. A "bug" is one root cause; one complaint can point to two bugs, and two complaints can point to the same bug.

| # | Complaint(s) | Symptom (what people saw) | Root cause (file, function, why it was wrong) | Fix | Test that proves it |
| --- | --- | --- | --- | --- | --- |
| 1 | C2 | Saturday 11 PM slot was missing at Vijay Nagar. | `src/slots.js`, `openHours()` ignored the configured `lateClose` time. | Used the configured late closing time for Friday and Saturday. | Test for Saturday late-night slot availability |
| 2 | C3 | Thursday 5 PM booking showed the wrong price. | `src/pricing.js`, `priceFor()` had incorrect peak-hour pricing logic. | Corrected the peak-hour condition to include 17:00. | Weekday box cricket pricing test |
| 3 | C5 | A valid +91 Indian mobile number was rejected. | `src/phone.js`, `normalisePhone()` did not handle country-code prefixes. | Added support for +91, 91, and 0 prefixes, spaces and hyphens. | Phone normalization tests |

## The migration I added

Added `db/migrations/002_prevent_double_bookings.sql`.

It creates a partial UNIQUE index on `holds(slot_id)` for holds whose status is active or confirmed.

JavaScript availability checks alone cannot prevent two simultaneous requests from passing the check before either inserts a hold. The database constraint ensures that only one active or confirmed hold can exist for a slot.

## Replay results

- Self-check day 2026-11-28: 497 requests; all responses matched expected results; fingerprint `43ce276db1`.
- Proof day 2026-12-05: 499 requests; grid digest `acaca68a`; fingerprint `c81cc53bd3`.

## One thing I learned

I learned how important timezone-independent date and time calculations are in a booking system. I also understood how database constraints prevent two users from booking the same slot simultaneously. Debugging and running automated tests helped me identify and fix issues systematically.