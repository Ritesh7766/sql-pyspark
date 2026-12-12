-- Window Frame Rows (Hard) · SQL
-- https://leetdata.ai/problems/window-frame-rows
-- Accepted on leetdata.ai · 2026-10-19

select page, date, visits,
sum(visits) over(
  partition by page
  order by date
  rows between 6 preceding and current row
) as rolling_7d_visits
from web_traffic
order by page, date;
