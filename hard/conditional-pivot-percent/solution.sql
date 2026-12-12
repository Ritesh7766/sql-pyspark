-- Device Mix as Row Percentages (Hard) · SQL
-- https://leetdata.ai/problems/conditional-pivot-percent
-- Accepted on leetdata.ai · 2026-10-23

select country,
100 * count(session_id) filter (where device = 'desktop') / count(session_id) as desktop_pct,
100 * count(session_id) filter (where device = 'tablet') / count(session_id) as tablet_pct,
100 * count(session_id) filter (where device = 'mobile') / count(session_id) as mobile_pct
from sessions
group by country
order by desktop_pct;
