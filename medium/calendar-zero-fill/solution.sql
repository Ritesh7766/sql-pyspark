-- Calendar Zero-Fill (Medium) · SQL
-- https://leetdata.ai/problems/calendar-zero-fill
-- Accepted on leetdata.ai · 2026-10-26

select day,
count(order_id) filter (where order_id is not null) as order_count
from calendar left join orders
on calendar.day = orders.order_date
group by day
order by day;
