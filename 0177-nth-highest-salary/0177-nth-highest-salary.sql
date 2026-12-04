CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
Declare M int;
Set M = N-1;
  RETURN (
      # Write your MySQL query statement below.
        Select distinct salary
        from employee
        order by salary desc
        limit M, 1
  );
END