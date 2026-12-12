-- Weighted Average (Medium) · SQL
-- https://leetdata.ai/problems/weighted-average
-- Accepted on leetdata.ai · 2026-10-21

select student_id,
round(
  sum(grade * credits) / sum(credits), 2
) as weighted_avg
from student_grades
group by student_id
order by student_id;
