# Write your MySQL query statement below
-- activity of a user
-- 2019-06-28 to 2019-07-27

select
activity_date as day,
 
 count(user_id) as active_users

 from 
 (
    select  distinct user_id, activity_Date
    from activity
    where activity_date between '2019-06-28' and '2019-07-27' 
    
 )
 as 
  a1
 group by activity_Date 

