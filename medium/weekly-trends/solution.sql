-- Weekly Trends (Medium) · SQL
-- https://leetdata.ai/problems/weekly-trends
-- Accepted on leetdata.ai · 2026-10-18

with weekly_metrics as (
  select 
    date_trunc('week', sale_date) as week_start,
    round(sum(revenue), 2) as weekly_revenue
  from daily_sales
  group by week_start
), combined_metric as (
  select 
  week_start, weekly_revenue,
  lag(weekly_revenue) over(order by week_start) as prev_week_revenue
  from weekly_metrics
)

select week_start, weekly_revenue, prev_week_revenue,
(weekly_revenue - prev_week_revenue) / prev_week_revenue * 100 as wow_change_pct
from combined_metric
where prev_week_revenue is not null
order by week_start;
