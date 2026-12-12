-- Null-Safe Aggregation (Easy) · SQL
-- https://leetdata.ai/problems/null-safe-aggregation
-- Accepted on leetdata.ai · 2026-10-21

select product_id,
avg(rating) filter (where rating is not null) as avg_rating,
count(review_id) filter (where rating is not null) as rated_count,
count(review_id) filter (where rating is null) as missing_count
from reviews group by product_id order by product_id;
