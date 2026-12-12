-- Multi Table Join (Medium) · SQL
-- https://leetdata.ai/problems/multi-table-join
-- Accepted on leetdata.ai · 2026-10-27

select order_id, name, product_name, quantity, price,
quantity * price as line_total
from customers join orders
using (customer_id) join products
using (product_id)
order by order_id;
