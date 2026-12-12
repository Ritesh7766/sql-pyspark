-- Count by Category (Easy) · SQL
-- https://leetdata.ai/problems/count-by-category
-- Accepted on leetdata.ai · 2026-10-21

-- Count the number of products in each category
select category, count(product_id) as product_count
from products group by category order by category;
