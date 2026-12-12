-- Customer Classification Engine (Hard) · SQL
-- https://leetdata.ai/problems/complex-case-logic
-- Accepted on leetdata.ai · 2026-11-02

select customer_id,
case
  when return_rate > 0.3 or (return_rate > 0.2 and avg_order_value < 50) then 'HIGH'
  when return_rate > 0.15 then 'MEDIUM'
  else 'LOW'
end as risk_flag,
case
  when total_purchases > 10000 and account_age_months > 24 then 'PLATINUM'
  when total_purchases > 5000 and account_age_months > 12 then 'GOLD'
  when total_purchases > 1000 then 'SILVER'
  else 'BRONZE'
end as tier,
case
  when tier = 'GOLD' then 15
  when tier = 'PLATINUM' then 20
  when tier = 'SILVER' then 10
  when tier = 'BRONZE' then 5
end as discount_pct
from customers
order by customer_id;
