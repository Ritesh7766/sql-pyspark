-- Multi-Level Aggregation Report (Hard) · SQL
-- https://leetdata.ai/problems/multi-level-aggregation
-- Accepted on leetdata.ai · 2026-10-23

select 'detail' as level,
region, category, sum(amount) as total_amount
from store_sales
group by region, category
union all
select 'region_total' as level,
region, 'ALL' as category, sum(amount) as total_amount
from store_sales
group by region
union all
select 'grand_total' as level,
'ALL' as region, 'ALL' as category, sum(amount) as total_amount
from store_sales
order by level, region, category;
