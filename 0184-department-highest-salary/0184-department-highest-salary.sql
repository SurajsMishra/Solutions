# Write your MySQL query statement below
With RankedEmployees AS (
    select name, salary, departmentId,
    Dense_rank() over (
        Partition by departmentId
        Order by salary desc
    ) As rnk
    From employee
)
Select d.name AS department,
r.name as employee,
r.salary as salary
from RankedEmployees as r
join department as d
on r.departmentId = d.id
where r.rnk = 1;