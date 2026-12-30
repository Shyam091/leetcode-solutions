# Write your MySQL query statement below
-- offline


-- each user
-- join date
-- as a buyer in 2019
select
u.user_id as buyer_id,
u.join_date as join_date,
COALESCE(count(o.buyer_id),0) as orders_in_2019
from
users as u
left join
orders as o
on u.user_id = o.buyer_id
and
o.order_Date between '2019-01-01'
and 
'2019-12-31'

group by u.user_id

