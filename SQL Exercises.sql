--1. Create a new database named "CompanyDB".
create database CompanyDB

--2. Create a schema named "Sales" within the "CompanyDB" database.
create schema Saless

--3. Create a table named "employees"
create sequence h
as int
start with 1
increment by 1
select next value for h

create table saless.employeess(
	employee_id INT default(next value for h),
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	salary DECIMAL(8,2)
)

--4. Alter the "employees" table to add a new column named "hire_date" with the data type DATE.
alter table saless.employeess
add hire_date DATE

-------------------------------------------------------------------

--1. Select all columns from the "employees" table.
select*
from saless.employeess

--2. Retrieve only the "first_name" and "last_name" columns from the "employees" table.
select first_name, last_name
from saless.employeess

--3. Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.
select first_name+' '+last_name as 'full name'
from saless.employeess

--4. Show the average salary of all employees. (Use AVG() function)
select AVG(salary) avg_salary
from saless.employeess

--5. Select employees whose salary is greater than 50000.
select*
from saless.employeess
where salary > 50000

--6. Retrieve employees hired in the year 2020.
select*
from saless.employeess
where year(hire_date) = 2020

--7. List employees whose last names start with 'S'.
select*
from saless.employeess
where last_name like 's%'

--8. Display the top 10 highest-paid employees.
select*
from saless.employeess
order by salary desc
offset 0 rows
fetch next 10 rows only

--9. Find employees with salaries between 40000 and 60000.
select*
from saless.employeess
where salary between 40000 and 60000

--10. Show employees with names containing the substring 'man'.
select*
from saless.employeess
where first_name like '%man%' or first_name like '%man' or first_name like 'man%'
or last_name like '%man%' or last_name like '%man' or last_name like 'man%'

--11. Display employees with a NULL value in the "hire_date" column.
select*
from saless.employeess
where hire_date is null

--12. Select employees with a salary in the set (40000, 45000, 50000).
select*
from saless.employeess
where salary in (40000, 45000, 50000)

--13. Retrieve employees hired between '2020-01-01' and '2021-01-01'.
select*
from saless.employeess
where hire_date between '2020-01-01' and '2021-01-01'

--14. List employees with salaries in descending order.
select*
from saless.employeess
order by salary desc

--15. Show the first 5 employees ordered by "last_name" in ascending order.
select*
from saless.employeess
order by last_name asc
offset 0 rows
fetch next 5 rows only

--16. Display employees with a salary greater than 55000 and hired in 2020.
select*
from saless.employeess
where salary > 55000
and year(hire_date) = 2020

--17. Select employees whose first name is 'John' or 'Jane'.
select*
from saless.employeess
where first_name like 'John' or first_name like 'Jane'

--18. List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
select*
from saless.employeess
where salary <= 55000
and hire_date > '2022-01-01'

--19. Retrieve employees with a salary greater than the average salary.
select*
from saless.employeess
where salary > (
select AVG(salary)
from saless.employeess
)

--20. Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)
select*
from saless.employeess
order by salary desc
offset 2 rows
fetch next 5 rows only

--21. List employees hired after '2021-01-01' in alphabetical order.
select*
from saless.employeess
where hire_date > '2021-01-01'
order by first_name

--22. Retrieve employees with a salary > 50000 and last name not starting with 'A'.
select*
from saless.employeess
where last_name not like 'A%' and salary > 50000

--23. Display employees with a salary that is not NULL.
select*
from saless.employeess
where salary is not null

--24. Show employees with names containing 'e' or 'i' and a salary > 45000.
select*
from saless.employeess
where first_name like '%e%' or first_name like 'e%' or first_name like '%e' or first_name like '%i%' or first_name like 'i%' or first_name like '%i' 
and last_name like '%e%' or last_name like 'e%' or last_name like '%e' or last_name like '%i%' or last_name like 'i%' or last_name like '%i'
and salary > 45000

--25. Create a new table named "departments"
create table saless.departments(
	department_id int primary key,
	department_name varchar(50),
	manager_id int references  saless.employeess(employee_id)
)

alter table saless.employeess
alter column employee_id int not null

alter table saless.employeess
add constraint pk_employeess primary key (employee_id)

--26. Assign each employee to a department by creating a "department_id" column in "employees" and making it a foreign key referencing "departments".department_id.
alter table saless.employeess
add department_id int

alter table saless.employeess
add constraint fk_department_id 
foreign key (department_id) references saless.departments(department_id)

--27. Retrieve all employees with their department names (Use INNER JOIN).
select first_name+' '+last_name full_name , department_name
from Saless.employeess e inner join Saless.departments d
on e.department_id = d.department_id

--28. Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
select first_name+' '+last_name full_name 
from Saless.employeess e left join Saless.departments d
on e.department_id = d.department_id
where e.department_id is null

--29. Show all departments and their employee count (Use JOIN and GROUP BY).
select d.department_name , COUNT(*) employee_count
from Saless.employeess e inner join Saless.departments d
on e.department_id = d.department_id
group by d.department_name

--30. Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
select d.department_name, e.first_name + ' ' + e.last_name as full_name, e.salary
from Saless.employeess e join Saless.departments d
on e.department_id = d.department_id
where e.salary = (
    select max(salary)
    from Saless.employeess
    where department_id = e.department_id
)
