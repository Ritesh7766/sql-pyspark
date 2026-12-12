-- Month-over-Month Growth (Medium) · SQL
-- https://leetdata.ai/problems/month-over-month-growth
-- Accepted on leetdata.ai · 2026-10-18

select month_date, revenue,
lag(revenue) over(order by month_date) as prev_month_revenue,
(revenue - prev_month_revenue) / prev_month_revenue * 100 as growth_pct
from monthly_revenue
qualify prev_month_revenue is not null
order by month_date;
