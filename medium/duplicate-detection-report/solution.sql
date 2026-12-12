-- Duplicate Detection Report (Medium) · SQL
-- https://leetdata.ai/problems/duplicate-detection-report
-- Accepted on leetdata.ai · 2026-10-22

select guest_email, checkin_date,
count(booking_id) as dup_count
from bookings
group by guest_email, checkin_date
having dup_count > 1
order by guest_email, checkin_date;
