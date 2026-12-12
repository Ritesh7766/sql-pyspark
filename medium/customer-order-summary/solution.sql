-- Customer Order Summary (Medium) · SQL
-- https://leetdata.ai/problems/customer-order-summary
-- Accepted on leetdata.ai · 2026-10-21

select name, city,
count(order_id) as total_orders,
coalesce(sum(amount), 0) as total_amount,
coalesce(avg(amount), 0) as avg_amount
from customers left join orders
using (customer_id)
group by customer_id, name, city
order by total_amount;
