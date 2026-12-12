-- Session Metrics Rollup (Hard) · SQL
-- https://leetdata.ai/problems/session-metrics-rollup
-- Accepted on leetdata.ai · 2026-10-24

with T as (
  select user_id, event_id, event_time, 
  lag(event_time) over(partition by user_id order by event_time) as prev_event_time,
  date_diff('minutes', prev_event_time, event_time) as gap
  from events
  order by user_id, event_time
), A as (
  select user_id, event_id, event_time,
  sum(
    case
      when gap > 30 then 1 else 0
    end
  )
  over(partition by user_id order by event_time) as session_id
  from T
)
select user_id, min(event_time) as session_start, count(event_id) as event_count,
date_diff('microseconds', session_start, max(event_time)) / 60000000.0 as duration_minutes
from A 
group by user_id, session_id
order by user_id, session_start;
