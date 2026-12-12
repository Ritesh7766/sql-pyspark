-- Arithmetic Columns (Easy) · SQL
-- https://leetdata.ai/problems/arithmetic-columns
-- Accepted on leetdata.ai · 2026-10-17

select product_name, revenue, cost, 
(revenue - cost) as profit, 
round((revenue - cost) / revenue * 100, 2) as margin_pct
from sales;
