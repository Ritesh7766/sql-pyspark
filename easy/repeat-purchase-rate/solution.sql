-- Repeat Purchase Rate (Easy) · SQL
-- https://leetdata.ai/problems/repeat-purchase-rate
-- Accepted on leetdata.ai · 2026-10-20

with A as (
  select count(distinct order_id) as cnt, customer_id
  from orders group by customer_id
  having cnt >= 2
)
select 
  (select count(distinct customer_id) from orders) as total_customers,
  count(A) as repeat_customers,
  repeat_customers * 100.0 / (
    select count(distinct customer_id) from orders
  ) as repeat_rate_pct
from A;
