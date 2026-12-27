# Write your MySQL query statement below

select 

t1.student_id,
t1.student_name,
t1.subject_name,
count(e.subject_name)
as attended_exams

from

(
select
*
from
students as s
join
subjects as sb
)
as t1
left join 
examinations as e
on t1.student_id = e.student_id
and t1.subject_name = e.subject_name

group by t1.student_id, t1.subject_name

order by t1.student_id, t1.subject_name