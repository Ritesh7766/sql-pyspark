-- Purchase Frequency Distribution (Medium) · SQL
-- https://leetdata.ai/problems/purchase-frequency-distribution
-- Accepted on leetdata.ai · 2026-10-22

-- The 'orders' table is pre-loaded.
with T as (
  select customer_id, count(order_id) as order_count,
  case
    when order_count = 1 then '1'
    when order_count > 1 and order_count <= 3 then '2-3'
    when order_count > 3 and order_count <= 5 then '4-5'
    when order_count >= 6 then '6+'
  end as bucket
  from orders
  group by customer_id
)
select bucket, count(customer_id) as customer_count
from T group by bucket order by bucket;
