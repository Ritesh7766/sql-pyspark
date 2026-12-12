-- Top N per Group (Medium) · SQL
-- https://leetdata.ai/problems/top-n-per-group
-- Accepted on leetdata.ai · 2026-10-17

select category, product_name, rating,
row_number() over(partition by category order by rating desc) as rank
from products
qualify rank <= 3
order by category, rank;
