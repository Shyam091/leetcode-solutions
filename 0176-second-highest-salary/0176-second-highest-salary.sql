# Write your MySQL query statement below

select (

select
 
 SecondHighestSalary

 from

 (

select 
distinct salary
as 
SecondHighestSalary

from

employee

order by salary desc limit 2 OFFSET 1
 )

as t
limit 1
)

as  SecondHighestSalary