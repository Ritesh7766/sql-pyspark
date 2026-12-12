-- URL Path Parsing (Medium) · SQL
-- https://leetdata.ai/problems/url-path-parsing
-- Accepted on leetdata.ai · 2026-10-22

select 
  coalesce(nullif(
    regexp_extract(url, 'https?://[^/]+/([^/?#]+)', 1), 
  ''), 'home') as section, count(view_id) as views
from pageviews
group by section
order by views desc, section;
