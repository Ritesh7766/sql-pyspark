-- Time Between Events (Medium) · SQL
-- https://leetdata.ai/problems/time-between-events
-- Accepted on leetdata.ai · 2026-10-17

select
  event_id,
  user_id,
  event_type,
  event_date,
  lag(event_date) over(partition by user_id order by event_date) as prev_event_date,
  date_diff('days', prev_event_date, event_date) as days_between
from events
qualify prev_event_date is not null;
