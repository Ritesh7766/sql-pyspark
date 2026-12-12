-- Average Order Value (Easy) · SQL
-- https://leetdata.ai/problems/average-order-value
-- Accepted on leetdata.ai · 2026-10-20

select customer_id, avg(amount) as avg_amount
from orders group by customer_id order by customer_id;
