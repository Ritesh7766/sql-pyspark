-- Complex Partitioning (Hard) · SQL
-- https://leetdata.ai/problems/complex-partitioning
-- Accepted on leetdata.ai · 2026-10-22

select order_id, customer_id, category, amount,
row_number() over(partition by customer_id order by amount desc) as customer_rank,
row_number() over(partition by category order by amount desc) as category_rank,
row_number() over(order by amount desc) as overall_rank
from orders order by customer_id, customer_rank;
