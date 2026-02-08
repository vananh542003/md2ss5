use ss5 ;
 CREATE TABLE employees(
  emp_id int primary key ,
  full_name varchar(100) not null ,
  department varchar(100) not null ,
  salary int not null check (salary > 0)
);
select department ,
COUNT(emp_id),
avg (salary)
from employees 
GROUP BY department 
having count(emp_id)>3
and
avg(salary) > 12000000 ;
