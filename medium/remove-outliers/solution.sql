-- Remove Outliers (Medium) · SQL
-- https://leetdata.ai/problems/remove-outliers
-- Accepted on leetdata.ai · 2026-10-30

with stats (std, mean) as (
  select stddev(value), mean(value)
  from measurements
)
select measurement_id, value, category
from measurements
where value 
between (select mean from stats) - 2 * (select std from stats) 
and (select mean from stats) + 2 * (select std from stats)
order by measurement_id;
