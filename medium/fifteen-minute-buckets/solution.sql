-- Fifteen-Minute Buckets (Medium) · SQL
-- https://leetdata.ai/problems/fifteen-minute-buckets
-- Accepted on leetdata.ai · 2026-10-22

select
time_bucket(interval '15 minutes', event_time) as bucket_start,
count(event_id) as event_count
from events
group by bucket_start
order by bucket_start;
