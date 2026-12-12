-- Sort Products (Easy) · SQL
-- https://leetdata.ai/problems/sort-products
-- Accepted on leetdata.ai · 2026-10-30

select name, category, price
from products
order by category, price desc;
