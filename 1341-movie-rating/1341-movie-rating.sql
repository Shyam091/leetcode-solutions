# Write your MySQL query statement below

-- name 

select name as results
from (
    select count(m.user_id)
    as count,
    u.name 
    from 
    users as u
    left join
    movierating as m
    on m.user_id = u.user_id
    group by m.user_id
    order by count desc, u.name limit 1
)
as t

union all

select  title as result
from (
    select 
 avg(
    case
    when mr.created_at between '2020-02-01' and '2020-02-29'
    then mr.rating
    else null
    end 
 ) 
 as rt_avg,
 m.title 

from movies as m
left join 
movierating as mr
 on m.movie_id = mr.movie_id

group by m.movie_id
order by  rt_avg desc , m.title  limit 1
)
as t2
