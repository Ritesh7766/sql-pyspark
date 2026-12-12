-- Count Distinct Users (Medium) · SQL
-- https://leetdata.ai/problems/count-distinct-users
-- Accepted on leetdata.ai · 2026-10-22

select page_url,
count(distinct user_id) as unique_visitors
from page_views
group by page_url
order by page_url desc;
