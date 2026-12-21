# Write your MySQL query statement below
-- customer_id, product_key

select 
c1.customer_id
from
customer as c1
left join
product as p1
on c1.product_key = p1.product_key
group by c1.customer_id
having count(distinct c1.product_key) = 
(
    select count(product_key)
    from 
    product
) 
