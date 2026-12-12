-- Activation Rate by Signup Week (Medium) · SQL
-- https://leetdata.ai/problems/activation-rate-by-signup-week
-- Accepted on leetdata.ai · 2026-10-26

with T as (
  select distinct user_id
  from signups join events
  using (user_id)
  where signup_time <= event_time 
  and event_time < signup_time + interval 7 day
  and event_type = 'project_created'
)
select date_trunc('week', S.signup_time) as week_start,
count(*) as signups, 
count(T.user_id) as activated,
activated * 100.0 / signups as activation_pct
from  signups as S left join T using (user_id) 
group by week_start order by week_start;
