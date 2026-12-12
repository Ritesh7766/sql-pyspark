-- Drop-Off Report (Easy) · SQL
-- https://leetdata.ai/problems/drop-off-report
-- Accepted on leetdata.ai · 2026-10-21

with T as (
  select step_number, step_name,
  count(distinct user_id) as users
  from funnel_steps
  group by step_number, step_name
  order by step_number
)
select step_number, step_name, users,
users * 100 / (
  select users from T
  where step_number = 1
) as pct_of_first
from T;
