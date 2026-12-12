-- Fill Null Values (Medium) · SQL
-- https://leetdata.ai/problems/fill-null-values
-- Accepted on leetdata.ai · 2026-10-30

select product_id,
name, coalesce(category, 'Uncategorized') as category,
coalesce(price, 0) as price,  coalesce(discount, 0) as discount
from products
order by product_id;
