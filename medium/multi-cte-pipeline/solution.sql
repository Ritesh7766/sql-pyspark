-- Multi-CTE Pipeline (Medium) · SQL
-- https://leetdata.ai/problems/multi-cte-pipeline
-- Accepted on leetdata.ai · 2026-10-22

with completed_orders as (
  select *
  from customers join orders
  using (customer_id)
  where status = 'completed'
), completed_orders_amount as (
  select customer_id, sum(amount) as total_revenue
  from completed_orders
  group by customer_id
)
select customer_id, customer_name, total_revenue
from customers join completed_orders_amount
using (customer_id)
where total_revenue > 500
order by total_revenue desc, customer_id;
