-- Min and Max Prices (Easy) · SQL
-- https://leetdata.ai/problems/min-max-prices
-- Accepted on leetdata.ai · 2026-10-21

select category, min(price) as min_price, max(price) as max_price
from products group by category;
