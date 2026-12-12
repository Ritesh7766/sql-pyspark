-- Power Users by Percentile Cutoff (Medium) · SQL
-- https://leetdata.ai/problems/power-users-percentile
-- Accepted on leetdata.ai · 2026-11-04

with T as (
  select user_id, count(event_id) as event_count
  from events
  group by user_id
), A as (
  select percentile_cont(0.9) within group (order by event_count) as cutoff
  from T
)
select user_id, event_count,
case
  when event_count >= cutoff then 'power'
  else 'regular'
end as segment
from T cross join A
order by user_id;
