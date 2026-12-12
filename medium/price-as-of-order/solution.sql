-- Price As-Of Order Time (Medium) · SQL
-- https://leetdata.ai/problems/price-as-of-order
-- Accepted on leetdata.ai · 2026-10-26

select order_id, orders.product_id as product_id,
price as unit_price, unit_price * quantity as order_total
from orders join price_history
on orders.product_id = price_history.product_id
and orders.order_time >= price_history.effective_from
qualify row_number() over (partition by order_id order by effective_from desc) == 1
order by order_id;
