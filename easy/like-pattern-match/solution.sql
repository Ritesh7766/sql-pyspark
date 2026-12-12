-- Like Pattern Match (Easy) · SQL
-- https://leetdata.ai/problems/like-pattern-match
-- Accepted on leetdata.ai · 2026-10-30

select product_name, price
from products
where product_name like 'Wireless%'
order by product_name;
