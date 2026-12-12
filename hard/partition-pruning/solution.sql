-- Partition Pruning (Hard) · SQL
-- https://leetdata.ai/problems/partition-pruning
-- Accepted on leetdata.ai · 2026-10-23

select event_type, count(event_id) as total_events,
count(distinct user_id) as unique_users,
avg(duration_sec) as avg_duration
from events
where event_date between date '2024-03-01' and date '2024-03-31'
group by event_type
order by total_events;
