-- Year-over-Year Growth (Hard) · SQL
-- https://leetdata.ai/problems/year-over-year-growth
-- Accepted on leetdata.ai · 2026-10-18

select year, quarter, revenue,
lag(revenue) over(partition by quarter order by year) as prev_year_revenue,
round((revenue - prev_year_revenue) / prev_year_revenue * 100, 2) as yoy_growth_pct
from quarterly_revenue order by quarter, year;
