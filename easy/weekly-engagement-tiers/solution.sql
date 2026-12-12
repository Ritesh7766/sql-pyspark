-- Weekly Engagement Tiers (Easy) · SQL
-- https://leetdata.ai/problems/weekly-engagement-tiers
-- Accepted on leetdata.ai · 2026-11-05

with T as (
  select user_id, count(event_id) as event_count
  from events
  group by user_id
)
select count(user_id) as user_count,
case
  when event_count >= 10 then 'power'
  when event_count >= 3 and event_count <= 9 then 'casual'
  when event_count >= 1 and event_count <= 2 then 'light'
end as tier
from T
group by tier
order by tier;
