-- QUALIFY: First Purchase (Easy) · SQL
-- https://leetdata.ai/problems/qualify-first-purchase
-- Accepted on leetdata.ai · 2026-10-17

select 
  customer_id, purchase_time, amount
from purchases
qualify row_number() over(partition by customer_id order by purchase_time) = 1;
