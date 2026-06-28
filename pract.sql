
Select Department, sum(salary) as Total_Salary,
from Employee
group by department;

Select E_Name,Department,Salary,Sum(Salary) over (Particition by Department) as Total Salary
from Employee;