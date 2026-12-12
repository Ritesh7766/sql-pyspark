-- Pivot Sales Data (Hard) · SQL
-- https://leetdata.ai/problems/pivot-sales-data
-- Accepted on leetdata.ai · 2026-10-23

select product_name,
sum(revenue) filter (where quarter = 'Q1') as q1_revenue,
sum(revenue) filter (where quarter = 'Q2') as q2_revenue,
sum(revenue) filter (where quarter = 'Q3') as q3_revenue,
sum(revenue) filter (where quarter = 'Q4') as q4_revenue
from sales
group by product_name
order by product_name;
