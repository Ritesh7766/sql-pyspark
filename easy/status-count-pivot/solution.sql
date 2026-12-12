-- Status Count Pivot (Easy) · SQL
-- https://leetdata.ai/problems/status-count-pivot
-- Accepted on leetdata.ai · 2026-10-21

select region,
count(order_id) filter (where status = 'pending') as pending_count,
count(order_id) filter (where status = 'completed') as completed_count,
count(order_id) filter (where status = 'cancelled') as cancelled_count
from orders
group by region 
order by region;
