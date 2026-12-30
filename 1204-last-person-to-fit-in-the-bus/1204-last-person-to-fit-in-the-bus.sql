# Write your MySQL query statement below
-- person id - 1 to n
-- turn  1 to n, n = number of rows
-- 1000 kg
-- last person



select 
person_name

from

(

select person_name,
sum(weight) over(order by turn)
as w_
from  queue

) as t

where w_ <= 1000 
order by w_ desc limit 1 