-- Funnel Step Conversion (Medium) · SQL
-- https://leetdata.ai/problems/funnel-step-conversion
-- Accepted on leetdata.ai · 2026-10-22

select
count(distinct user_id) filter (where event_type = 'view') as view_users,
count(distinct user_id) filter (where event_type = 'purchase') as purchase_users,
count(distinct user_id) filter (where event_type = 'cart') as cart_users,
purchase_users * 100.0 / cart_users as purchase_pct_of_cart,
cart_users * 100.0 / view_users as cart_pct_of_view
from events;
