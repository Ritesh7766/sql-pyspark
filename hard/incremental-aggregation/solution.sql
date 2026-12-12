-- Incremental Aggregation (Hard) · SQL
-- https://leetdata.ai/problems/incremental-aggregation
-- Accepted on leetdata.ai · 2026-10-19

select month, region, revenue, expenses,
sum(revenue) over(partition by region order by month) as cumulative_revenue,
sum(expenses) over(partition by region order by month) as cumulative_expenses,
cumulative_revenue - cumulative_expenses as cumulative_profit
from monthly_financials order by region, month;
