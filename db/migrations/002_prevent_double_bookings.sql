-- Prevent two active or confirmed bookings for the same slot.
CREATE UNIQUE INDEX one_live_hold_per_slot
ON holds (slot_id)
WHERE status IN ('active', 'confirmed');