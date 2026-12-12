-- Sum by Region (Easy) · SQL
-- https://leetdata.ai/problems/sum-by-region
-- Accepted on leetdata.ai · 2026-10-20

select region, sum(amount) as total_sales
from sales group by region order by region;
