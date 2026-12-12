-- Active in Every Quarter (Medium) · SQL
-- https://leetdata.ai/problems/active-every-quarter
-- Accepted on leetdata.ai · 2026-10-22

select customer_id, count(order_id) as total_orders
from (select customer_id,
count(distinct date_trunc('quarter', order_date)) as quarters
from orders
group by customer_id
having quarters = 4)
join orders using (customer_id)
group by customer_id
order by customer_id;
