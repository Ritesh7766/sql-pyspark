-- LAG & LEAD Comparison (Medium) · SQL
-- https://leetdata.ai/problems/lag-lead-comparison
-- Accepted on leetdata.ai · 2026-10-18

select ticker, date, price,
lag(price) over (partition by ticker order by date) as prev_price,
lead(price) over (partition by ticker order by date) as next_price
from stock_prices
order by ticker, date;
