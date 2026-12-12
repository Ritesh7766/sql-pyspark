-- Anti Join Pattern (Medium) · SQL
-- https://leetdata.ai/problems/anti-join-pattern
-- Accepted on leetdata.ai · 2026-10-25

select product_id, product_name, category
from products where product_id not in (
  select distinct product_id from
  order_items
)
order by product_id;
