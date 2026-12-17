# Write your MySQL query statement below
 # process id,  machine id -> activity - start, end
# average time
# end time - start time : time to end one proces
# average time per machine

select a1.machine_id, ROUND(AVG(a2.timestamp - a1.timestamp),3) as processing_time
from activity as a1
join 
activity as a2
on a1.machine_id = a2.machine_id 
and a1.process_id = a2.process_id
and a1.activity_type = 'start'
and a2.activity_type = 'end'
group by a1.machine_id