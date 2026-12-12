-- NTILE Buckets (Medium) · SQL
-- https://leetdata.ai/problems/ntile-buckets
-- Accepted on leetdata.ai · 2026-10-18

select
    name,
    price,
    ntile(4) over(order by price) as quartile
from products
order by quartile, price;
