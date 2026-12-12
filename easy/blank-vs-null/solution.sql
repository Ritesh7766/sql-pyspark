-- Blank vs NULL (Easy) · SQL
-- https://leetdata.ai/problems/blank-vs-null
-- Accepted on leetdata.ai · 2026-10-17

select comment_id, comments,
case
  when comments is null then 'missing'
  when trim(comments) = '' then 'blank'
  else 'has_text'
end as comment_class
from feedback;
