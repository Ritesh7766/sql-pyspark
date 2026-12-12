-- Inner Join Basics (Medium) · SQL
-- https://leetdata.ai/problems/inner-join-basics
-- Accepted on leetdata.ai · 2026-10-27

select order_id, name, email, product, amount
from customers join orders
using (customer_id)
order by order_id;
