-- Peak Hour Analysis (Medium) · SQL
-- https://leetdata.ai/problems/peak-hour-analysis
-- Accepted on leetdata.ai · 2026-10-17

with counts as (
  select extract(hour from request_time) as hour,
  count(*) as request_count
  from web_requests
  group by hour
)
select hour, rank() over(order by request_count desc) as rank, request_count
from counts
qualify rank <= 5
order by rank, hour;
