-- Date Range Overlap (Hard) · SQL
-- https://leetdata.ai/problems/date-range-overlap
-- Accepted on leetdata.ai · 2026-10-27

-- The 'reservations' table is pre-loaded.

SELECT
  r1.room_id,
  r1.reservation_id AS reservation_id_1,
  r2.reservation_id AS reservation_id_2,
  greatest(r1.check_in, r2.check_in) AS overlap_start,
  least(r1.check_out, r2.check_out) AS overlap_end,
  date_diff('day', overlap_start, overlap_end) AS overlap_days
FROM reservations r1
JOIN reservations r2
  ON r1.room_id = r2.room_id
  AND r1.reservation_id < r2.reservation_id
  AND ((r1.check_in > r2.check_in and r1.check_in < r2.check_out)
  or (r1.check_out > r2.check_in and r1.check_out < r2.check_out))
ORDER BY r1.room_id, reservation_id_1, reservation_id_2;
