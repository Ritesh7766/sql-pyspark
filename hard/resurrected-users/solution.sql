-- Resurrected Users (Hard) · SQL
-- https://leetdata.ai/problems/resurrected-users
-- Accepted on leetdata.ai · 2026-10-19

with T as (
  select event_id, user_id, event_time,
  lag(event_time) over(partition by user_id) as prev_event_time,
  datediff('day', prev_event_time, event_time) as gap,
  case
    when gap > 30 then 1 else 0
  end as resurrection
  from activity
  order by user_id, event_time
)
select date_trunc('month', event_time) as month,
sum(resurrection) as resurrections
from T group by month having resurrections > 0
order by month;
