-- Above Category Average Spend (Medium) · SQL
-- https://leetdata.ai/problems/above-category-average-spend
-- Accepted on leetdata.ai · 2026-10-21

with T as (
  select category, avg(price) as avg_price
  from products group by category
)
select product_id, product_name, category, price
from products join T
using (category)
where avg_price < price
order by category, product_id;
