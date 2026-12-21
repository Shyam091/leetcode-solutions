# Write your MySQL query statement below

-- sale in a year 

select s1.product_id,
s1.first_year,
s2.quantity,
s2.price

from
(

    select product_id,
    min(year) as first_year
    from sales
    group by product_id -- this way we will get product id of the min year

)
as s1

join

sales as s2

on s1.product_id = s2.product_id
and s1.first_year = s2.year



