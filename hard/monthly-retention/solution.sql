-- Monthly Retention Analysis (Hard) · SQL
-- https://leetdata.ai/problems/monthly-retention
-- Accepted on leetdata.ai · 2026-10-24

with user_cohorts as (
  select user_id, date_trunc('month', min(activity_date)) as cohort_month
  from user_activity
  group by user_id
), user_months as (
  select distinct user_id, date_trunc('month', activity_date) as activity_month
  from user_activity
), retention_data as (
  select cohort_month, 
  date_diff('month', cohort_month, activity_month) as month_number,
  count(distinct user_id) as retained_users
  from user_cohorts join user_months using (user_id)
  group by cohort_month, month_number
), cohort_sizes as (
  select cohort_month, retained_users as cohort_size
  from retention_data
  where month_number = 0
)
select cohort_month, month_number, retained_users,
retained_users * 100.0 / cohort_size as retention_rate
from retention_data join cohort_sizes
using (cohort_month) order by cohort_month, month_number;
