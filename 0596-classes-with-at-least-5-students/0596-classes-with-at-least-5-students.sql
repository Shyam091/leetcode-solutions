# Write your MySQL query statement below
-- class with atleast 5 students


    select class 
    from courses
    group by class
    having count(student) >= 5
