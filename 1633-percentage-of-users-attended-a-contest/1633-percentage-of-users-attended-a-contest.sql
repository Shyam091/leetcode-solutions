# Write your MySQL query statement below


select r.contest_id,  
round(
    count(r.user_id) / (select count(*) from users) * 100,2
)
as percentage
from register as r
left join 
users as u
on u.user_id = r.user_id

group by contest_id
order by percentage desc, contest_id asc