-- Daily Active Users (Medium) · SQL
-- https://leetdata.ai/problems/daily-active-users
-- Accepted on leetdata.ai · 2026-10-21

select event_date,
count(distinct user_id) as active_users
from events
group by event_date
order by event_date;
