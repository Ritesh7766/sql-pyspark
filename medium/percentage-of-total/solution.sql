-- Percentage of Total (Medium) · SQL
-- https://leetdata.ai/problems/percentage-of-total
-- Accepted on leetdata.ai · 2026-10-22

select department,
sum(amount) as total_sales,
total_sales / (select sum(amount) from sales) * 100.0 as pct_of_total
from sales
group by department
order by department;
