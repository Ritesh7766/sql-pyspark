-- Filter Before Join (Hard) · SQL
-- https://leetdata.ai/problems/filter-before-join
-- Accepted on leetdata.ai · 2026-10-27

select customer_id, name, sum(amount) as total_revenue,
count(order_id) as order_count,
from customers join orders
using (customer_id)
where status = 'completed'
and region = 'West'
group by customer_id, name
order by total_revenue;
