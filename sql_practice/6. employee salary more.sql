SELECT e.name as EMPLOYEE
from employee e 
join employee m   
on e.managerId = m.Id 
where e.salary > m.salary;