# Write your MySQL query statement below
-- employee with project 
-- each project
select p.project_id, 
round(avg(e.experience_years),2)
 as average_years
from project as p
left join 
employee as e
on p.employee_id = e.employee_id
group by p.project_id
