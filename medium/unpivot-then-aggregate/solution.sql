-- Unpivot Then Aggregate (Medium) · SQL
-- https://leetdata.ai/problems/unpivot-then-aggregate
-- Accepted on leetdata.ai · 2026-10-21

with metrics as (
  select 'visits' as metric, visits as value
  from daily_metrics
  union all
  select 'signups' as metric, signups as value
  from daily_metrics
  union all
  select 'purchases' as metric, purchases as value
  from daily_metrics
)
select sum(value) as total_value, metric
from metrics group by metric order by metric;
