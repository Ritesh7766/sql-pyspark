-- First and Last Order Pivot (Hard) · SQL
-- https://leetdata.ai/problems/first-last-pivot
-- Accepted on leetdata.ai · 2026-10-23

-- The 'orders' table is pre-loaded.
-- arg_min(channel, order_ts): the channel value on the row with the smallest order_ts.
select
  customer_id,
  min(order_ts) as first_order_ts,
  max(order_ts) as last_order_ts,
  arg_min(channel, order_ts) as first_channel,
  arg_max(channel, order_ts) as last_channel
from orders
group by customer_id;
