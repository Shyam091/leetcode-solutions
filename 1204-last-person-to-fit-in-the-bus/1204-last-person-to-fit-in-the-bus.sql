# Write your MySQL query statement below
-- person id, person name, weight, turn
-- 1->n
-- 1000kg

select person_name
from 
(
select person_name,
sum(weight) over(order by turn) as w
from queue
)
as q
where w <= 1000
order by w desc limit 1


