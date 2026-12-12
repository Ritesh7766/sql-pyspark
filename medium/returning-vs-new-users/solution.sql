-- Returning vs New Users (Medium) · SQL
-- https://leetdata.ai/problems/returning-vs-new-users
-- Accepted on leetdata.ai · 2026-10-17

with T as (
  select distinct user_id, date_trunc('day', event_time) as day,
  rank() over(partition by user_id order by day) as rank
  from activity
)
select day,
count(*) filter (rank = 1) as new_users,
count(*) filter (rank <> 1) as returning_users
from T
group by day
order by day;
