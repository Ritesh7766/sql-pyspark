-- Custom Sort Priority (Easy) · SQL
-- https://leetdata.ai/problems/custom-sort-priority
-- Accepted on leetdata.ai · 2026-10-30

select ticket_id, priority,
case
  when priority = 'critical' then 1
  when priority = 'high' then 2
  when priority = 'medium' then 3
  when priority = 'low' then 4
end as sort_rank
from tickets
order by sort_rank, ticket_id;
