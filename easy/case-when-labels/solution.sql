-- Case When Labels (Easy) · SQL
-- https://leetdata.ai/problems/case-when-labels
-- Accepted on leetdata.ai · 2026-10-30

select name, score,
case
  when score >= 90 then 'A'
  when score >= 80 then 'B'
  when score >= 70 then 'C'
  when score >= 60 then 'D'
  else 'F'
end as grade
from students;
