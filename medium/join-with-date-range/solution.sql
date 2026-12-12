-- Join with Date Range (Medium) · SQL
-- https://leetdata.ai/problems/join-with-date-range
-- Accepted on leetdata.ai · 2026-10-27

select events.user_id as user_id,
event_id, event_type, sub_id, plan, event_date
from subscriptions join events
on subscriptions.user_id = events.user_id 
and start_date <= event_date and event_date <= end_date
order by user_id, event_date;
