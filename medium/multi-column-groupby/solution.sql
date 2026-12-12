-- Multi-Column Group By (Medium) · SQL
-- https://leetdata.ai/problems/multi-column-groupby
-- Accepted on leetdata.ai · 2026-10-22

select region, product_category,
sum(amount) as total_sales
from sales
group by region, product_category
order by region, product_category;
