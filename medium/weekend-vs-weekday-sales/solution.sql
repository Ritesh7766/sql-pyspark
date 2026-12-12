-- Weekend vs Weekday Sales (Medium) · SQL
-- https://leetdata.ai/problems/weekend-vs-weekday-sales
-- Accepted on leetdata.ai · 2026-10-22

with T as (
  select sale_id, sale_date, amount,
  case
    when isodow(sale_date) >= 1 and isodow(sale_date) <= 5 then 'weekday'
    else 'weekend'
  end as day_type
  from sales
)
select day_type, sum(amount) as total_revenue, avg(amount) as avg_sale
from T group by day_type order by day_type;
