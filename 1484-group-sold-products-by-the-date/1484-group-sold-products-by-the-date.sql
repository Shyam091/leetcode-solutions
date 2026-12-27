# Write your MySQL query statement below

select 
sell_Date,
count(sell_Date)
as num_sold,
 group_concat(distinct product order by product separator ',') as products

from 

(

select
distinct 
sell_date,
product

from activities

)

as t1

group by sell_Date