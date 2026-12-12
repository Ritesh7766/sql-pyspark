-- Normalize Denormalized Orders (Hard) · SQL
-- https://leetdata.ai/problems/data-normalization
-- Accepted on leetdata.ai · 2026-10-23

with T as (
  select count(distinct order_id) as customer_order_count,
  customer_email
  from order_items
  group by customer_email
), A as (
  select distinct product_name, avg(unit_price) as product_avg_price
  from order_items
  group by product_name
)
select order_id, order_date, customer_email, product_name, quantity,
unit_price, quantity * unit_price as line_total, customer_order_count, product_avg_price
from order_items join T using(customer_email)
join A using (product_name);
