-- Union Datasets (Easy) · SQL
-- https://leetdata.ai/problems/union-datasets
-- Accepted on leetdata.ai · 2026-10-30

select customer_name, amount, order_date, 'online' as source
from online_orders
union all
select customer_name, amount, order_date, 'store' as source
from store_orders
order by order_date;
