# Write your MySQL query statement below
SELECT email AS Email
From person
group  by email
having count(*) > 1;