-- Events per Active User (Easy) · SQL
-- https://leetdata.ai/problems/events-per-active-user
-- Accepted on leetdata.ai · 2026-10-21

select date_trunc('day', event_time) as day,
count(distinct user_id) as active_users,
count(event_id) as total_events,
total_events * 1.0 / active_users as events_per_user
from events group by day order by day;
