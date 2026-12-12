-- Event Duration (Medium) · SQL
-- https://leetdata.ai/problems/event-duration
-- Accepted on leetdata.ai · 2026-10-22

with T as (
  select * from
  (select session_id, user_id, 
  event_date as start_date
  from session_events
  where event_type = 'start')
  join
  (select session_id, user_id, 
  event_date as end_date
  from session_events
  where event_type = 'end')
  using (session_id, user_id)
)
select session_id, user_id, start_date, end_date,
date_diff('day', start_date, end_date) as duration_days
from T order by session_id;
