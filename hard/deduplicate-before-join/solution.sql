-- Deduplicate Before Join (Hard) · SQL
-- https://leetdata.ai/problems/deduplicate-before-join
-- Accepted on leetdata.ai · 2026-10-23

with T as (
  select distinct user_id,
  event_type, event_date, value
  from events
)
select user_id, username, tier,
count(event_date) as total_events,
sum(value) as total_value 
from T join users
using(user_id) 
group by user_id, username, tier
order by total_value desc;
