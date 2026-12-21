# Write your MySQL query statement below
-- user, followed

select user_id,
count(follower_id)
as
followers_count
from
followers
group by user_id
order by user_id asc