-- Running Sum Window (Medium) · SQL
-- https://leetdata.ai/problems/running-sum-window
-- Accepted on leetdata.ai · 2026-10-17

select region, date, amount, 
sum(amount) over (
    partition by region 
    order by date
) as running_total
from daily_sales
order by region, date;
