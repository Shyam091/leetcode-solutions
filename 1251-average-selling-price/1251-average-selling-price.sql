# Write your MySQL query statement below
-- average selling price for each product- 2 figure rounded

select  p.product_id,  

        Round(
            ifnull(sum(p.price * u.units) / sum(u.units),0),2
        )
        as average_price

from prices as p
left join 
unitssold as u
on p.product_id = u.product_id
and u.purchase_date between p.start_Date and p.end_date

group by product_id 