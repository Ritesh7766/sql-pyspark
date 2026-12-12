-- Efficient Distinct with GROUP BY (Hard) · SQL
-- https://leetdata.ai/problems/efficient-distinct
-- Accepted on leetdata.ai · 2026-10-23

select resource, method,
count(log_id) as request_count,
count(distinct user_id) as unique_users,
avg(response_ms) as avg_response_ms,
count(log_id) filter (where status_code >= 400) as error_count
from access_log 
group by resource, method
order by resource, method;
