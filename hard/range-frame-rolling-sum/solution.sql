-- RANGE Frame Rolling Sum (Hard) · SQL
-- https://leetdata.ai/problems/range-frame-rolling-sum
-- Accepted on leetdata.ai · 2026-10-20

select store_id, sale_day, revenue,
sum(revenue) over(
  partition by store_id
  order by sale_day
  range between interval '6 days'
  preceding and current row
) as revenue_7d
from store_sales
order by store_id, sale_day;
