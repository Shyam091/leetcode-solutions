# Write your MySQL query statement below
-- id, name, sl, dp


select 
t2.name as department,
t1.name as employee,
t1.salary as salary
from
 employee as t1
 left join
 department as t2
 on t1.departmentid = t2.id
 where (t1.departmentid, t1.salary)

 in (

select
e.departmentid,
max(e.salary) as salary
from
employee as e
left join
department as d
on 
e.departmentid = d.id
group by d.id

 )





