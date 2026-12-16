# Write your MySQL query statement below
# har saled id - product name, year, price

select p.product_name, s.year, s.price 
from sales as s
left join
product  as p
on p.product_id = s.product_id ;