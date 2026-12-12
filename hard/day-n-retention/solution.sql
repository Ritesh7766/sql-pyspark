-- Day-1 / Day-7 Retention (Hard) · SQL
-- https://leetdata.ai/problems/day-n-retention
-- Accepted on leetdata.ai · 2026-10-27

with T as (
    select date_trunc('day', signup_time) as signup_date, 
    count(distinct user_id) as cohort_size,
    count(distinct user_id) filter (where date_diff('day', signup_time, event_time) = 1) as d1,
    count(distinct user_id) filter (where date_diff('day', signup_time, event_time) = 7) as d7
    from signups left join activity
    using (user_id)
    group by signup_date
)
select signup_date, cohort_size,
d1 * 100.0 / cohort_size as d1_pct,
d7 * 100.0 / cohort_size as d7_pct
from T order by signup_date;
