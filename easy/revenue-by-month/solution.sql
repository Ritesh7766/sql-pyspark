-- Revenue by Month (Easy) · SQL
-- https://leetdata.ai/problems/revenue-by-month
-- Accepted on leetdata.ai · 2026-10-21

select extract(month from sale_date) as month,
sum(amount) as total_revenue, 
count(sale_id) as transaction_count
from sales group by month order by month;
