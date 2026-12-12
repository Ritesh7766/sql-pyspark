-- Many to Many Join (Medium) · SQL
-- https://leetdata.ai/problems/many-to-many-join
-- Accepted on leetdata.ai · 2026-10-27

select student_name, course_name, credits, grade
from students join enrollments
using (student_id) join courses
using (course_id)
order by student_name, course_name;
