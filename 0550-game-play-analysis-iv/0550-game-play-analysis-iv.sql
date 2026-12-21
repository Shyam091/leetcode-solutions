# Write your MySQL query statement below
-- player id, device_id
-- activity of a player of some game

select
round(

count(distinct a1.player_id)
/
    (select  count(distinct player_id) from activity ),2
)
as fraction
from 
(
    select player_id, min(event_date)
    as first_date
    from activity
    group by player_id
) as a1
 join 
activity as a2
 on a1.player_id = a2.player_id
 where datediff(a2.event_date, a1.first_date) = 1
