-- Pre-Aggregate Before Join (Hard) · SQL
-- https://leetdata.ai/problems/pre-aggregate-join
-- Accepted on leetdata.ai · 2026-10-23

with T as (
  select product_id,
  sum(quantity * price) as total_revenue,
  sum(quantity) as total_units,
  count(distinct order_id) as order_count
  from line_items
  group by product_id
)
select product_id, product_name, category,
total_revenue, total_units, order_count
from T join products using (product_id)
order by total_revenue;
