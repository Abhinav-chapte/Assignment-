-- Q1. Create a database named company_db
CREATE DATABASE company_db;

-- Q2. Select and use the company_db database
USE company_db;

-- Q3–Q8. Create employees table with constraints
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,              
    employee_name VARCHAR(100) NOT NULL,      
    department_id INT,
    salary DECIMAL(10,2) CHECK (salary > 0),  
    city VARCHAR(50) DEFAULT 'Hyderabad',     
    hire_date DATE,
    email VARCHAR(100) UNIQUE                 
);

-- Q9–Q10. Create departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget DECIMAL(12,2)
);

-- Q11. Create projects table
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    department_id INT,
    budget DECIMAL(12,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Q12. Add FOREIGN KEY from employees.department_id to departments.department_id
ALTER TABLE employees
ADD CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id);


-- Q13. Insert one employee record
INSERT INTO employees (employee_id, employee_name, department_id, salary, city, hire_date, email)
VALUES (1, 'Ravi Kumar', 101, 50000, 'Hyderabad', '2024-06-01', 'ravi.kumar@example.com');

-- Q14. Insert five employee records in a single INSERT
INSERT INTO employees (employee_id, employee_name, department_id, salary, employee_city, hire_date, email)
VALUES
(7, 'abhi Sharma', 110, 80000, 'Delhi', '2025-07-01', 'abhi.sharma@example.com'),
(8, 'abhinav Reddy', 111, 58000, 'hyd', '2023-07-15', 'abhinav.reddy@example.com'),
(9, 'Meeta Gupta', 112, 90000, 'Mumbai', '2026-08-01', 'meeta.gupta@example.com'),
(10, 'Alter Singh', 113, 76000, 'hyd', '2022-08-10', 'alter.singh@example.com'),
(11, 'ram Nair', 114, 95000, 'Chennai', '2021-08-20', 'ram.nair@example.com');
select * from employees;

-- Q15. Insert a department record
INSERT INTO departments (department_id, department_name, location, budget)
VALUES (113, 'Sales', 'Hyderabad', 2000000),
(115, 'HR', 'Delhi', 1500000),
(116, 'IT', 'Mumbai', 3000000),
(117, 'Finance', 'Chennai', 2500000);

-- Q16. Create students table with constraints
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age > 0),
    city VARCHAR(50) DEFAULT 'Hyderabad'
);

-- Q17. Create attendance table
CREATE TABLE attendance (
    employee_id INT,
    attendance_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


-- Q18. Create a table only if it does not already exist
CREATE TABLE IF NOT EXISTS projects_backup (
    project_id INT,
    project_name VARCHAR(100)
);

-- Q19. Describe/display structure of employees table
DESCRIBE employees;

-- Q20. Drop a temporary table named temp_data if it exists
DROP TABLE IF EXISTS temp_data;

-- 2. Basic SELECT & Filtering (21–45)
-- Q21. Display all columns from the employees table.
select * from employees;

-- Q22. Display only employee_name and salary.
select employee_name,salary from employees;

-- Q23. Display employees who live in Hyderabad.
select * from employees where city = "hyderabad";

-- Q24. Display employees whose salary is greater than 60000.
select * from employees where salary > 60000;

-- Q25. Display employees whose salary is less than or equal to 50000.
select * from employees where salary <=50000;

-- Q26. Display employees whose salary is between 50000 and 70000.
select * from employees where salary between 5000 and 70000;

-- Q27. Display employees who live in Hyderabad, Bangalore, or Mumbai using IN.
select * from employees where city in ('hyderabad','bangalore','mumbai');

-- Q28. Display employees who do not live in Hyderabad.
select * from employees where city !='hyderabad';

-- Q29. Display employees whose names start with 'A'.
select * from employees where employee_name like "a%";

-- Q30. Display employees whose names end with 'a'.
select * from employees where employee_name like "%a";

-- Q31. Display employees whose names contain the letter 'i'.
select * from employees where employee_name like  "%i%";

-- Q32. Display employees whose department is NULL.
select * from employees where department_id = null;

-- Q33. Display employees whose department is NOT NULL.
select * from employees where department_id is not null;

-- Q34. Display employees hired after 2022-01-01.
select * from employees where hire_date > '2024-06-10'; 

-- Q35. Display employees hired between two given dates.
select * from employees where hire_date between "2024-07-01" and"2024-08-10";

-- Q36. Display employees with salaries greater than 50000 AND who live in Hyderabad.
select * from employees where salary > 50000 and city = 'hyderabad';

-- Q37. Display employees who live in Hyderabad OR earn more than 70000.
select * from employees where  city = 'hyderabad' or salary >70000;

-- Q38. Display employees who are NOT in the HR department.
select * from employees as e
right join departments as d
on e.department_id = d.department_id where department_name != 'hr';

-- Q39. Display distinct cities from the employees table.
select distinct city from employees ;

-- Q40. Display distinct departments from the employees table.
select distinct department_id from employees ;

-- Q41. Display employees sorted by salary in ascending order.
select * from employees order by salary ;

-- Q42. Display employees sorted by salary in descending order.
select * from employees order by salary desc ;

-- Q43. Display employees sorted first by department and then by salary descending.
select * from employees order by department_id desc, salary desc ;

-- Q44. Display the first 5 employees after sorting by employee_id.
select * from employees order by employee_id desc limit 5;

-- Q45. Display the top 3 highest-paid employees.
select * from employees order by salary desc limit 3;

-- 3. UPDATE, DELETE, ALTER & Basic Functions (46–65)
-- Q46. Update the salary of one employee using employee_id.
update employees set  salary = 52000 where employee_id=5;

-- Q47. Increase the salary of all employees by 10 percent.
update employees set salary = salary+(salary*0.10) ;

-- Q48. Increase the salary of employees in the Data Science department by 5000.
update employees set salary =salary+5000 
where department_id =
(select department_id from departments where department_name="hr");

-- Q49. Change the city of all employees currently living in Bangalore to Bengaluru.
update employees set city="hyd" where city = "hyderabad";

-- Q50. Delete one employee using employee_id.
delete from employees where employee_id = 3;

-- Q51. Delete employees whose salary is below a specified amount.
delete from employees where salary < 56000;

-- Q52. Add an email column to the employees table.


-- Q53. Add a phone_number column to the employees table.
alter table employees add column phone_num bigint not null;

-- Q54. Modify the length of the employee_name column.
alter table employees modify employee_name varchar(50) ;

-- Q55. Rename the city column to employee_city.
alter table employees change column city  employee_city varchar(30) not null;

-- Q56. Drop the phone_number column.
alter table employees
drop column phone_num ;

-- Q57. Display employee names in uppercase.
select upper(employee_name) from employees;

-- Q58. Display employee names in lowercase.
select lower(employee_name) from employees;

-- Q59. Display the length of every employee name.
select length(employee_name) from employees;

-- Q60. Display the first three characters of every employee name.
select left(employee_name,3) from employees;

-- Q61. Display employee_name and salary rounded to the nearest thousand using an appropriate expression.
select employee_name ,round(salary,-3) from employees;

-- Q62. Display the current date.
select current_date();

-- SQL Practice Bank • Page 2
-- Q63. Calculate how many years each employee has worked using hire_date.
select  timestampdiff(year,hire_date,curdate()) as emp_worked from employees ;
 
-- Q64. Replace NULL department values with 'Unassigned' in the query result.
select employee_id,employee_name,ifnull(department_id, 'Unassigned') as department
from employees;

-- Q65. Use CASE to label employees as Low, Medium, or High salary based on salary ranges
select employee_name ,salary , 
case 
when salary < 70000 then "low"
when salary >70000 and salary < 73000 then "medium"
when salary > 73000 then "high"  
end as employee_id from employees ;

-- 4. Aggregate Functions, GROUP BY & HAVING (66–90)
-- Q66. Find the total number of employees.
select count(*) from employees;

-- Q67. Find the total salary paid to all employees.
select sum(salary) from employees;

-- Q68. Find the average salary of all employees.
select avg(salary) from employees;

-- Q69. Find the highest salary.
select max(salary) from employees;

-- Q70. Find the lowest salary.
select min(salary) from employees;

-- Q71. Find the number of employees in Hyderabad.
select count(*) from employees where employee_city = "hyd";

-- Q72. Find the total salary paid to employees in Mumbai.
select sum(salary) from employees where employee_city = "delhi";

-- Q73. Find the average salary of employees in Bangalore.
select avg(salary) from employees where employee_city = "hyd";

-- Q74. Find the number of employees in each department.
select count(*),department_id from employees group by department_id;

-- Q75. Find the average salary in each department.
select avg(salary),department_id from employees group by department_id;

-- Q76. Find the maximum salary in each department.
select max(salary),department_id from employees group by department_id;

-- Q77. Find the minimum salary in each department.
select min(salary),department_id from employees group by department_id;

-- Q78. Find the total salary in each department.
select sum(salary) , department_id from employees group by department_id;

-- Q79. Find the number of employees in each city.
select count(*) from employees group by employee_city;

-- Q80. Find the average salary in each city.
select avg(salary) from employees group by employee_city;

-- Q81. Find departments having more than 5 employees.
select department_id from employees group by department_id having count(employee_name) >5;

-- Q82. Find departments whose average salary is greater than 60000.?
select department_id, salary from employees  where salary > ( select avg(salary) from employees);

-- Q83. Find cities whose total salary is greater than 200000.
select location from departments where employees.salary  > 200000 ;

-- Q84. Find the department with the highest total salary.
SELECT department_id, SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
ORDER BY total_salary DESC
LIMIT 1;

-- Q85. Find the department with the highest average salary.
SELECT department_id, AVG(salary) AS total_salary
FROM employees
GROUP BY department_id
ORDER BY total_salary DESC
LIMIT 1;

-- Q86. Display employee count and average salary for each department and city combination.
SELECT department_id, employee_city,
       COUNT(*) AS employee_count,
       AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id, employee_city;

-- Q87. Find the difference between the maximum and minimum salary in each department.
select department_id,max(salary) - max(salary) as diff from employees as e 
group by department_id;

 -- /////////////////
select d.department_name , max(salary) - max(salary) as diff from employees e 
join departments d
on e.department_id= d.department_id
group by department_name;

-- Q88. Find departments where the maximum salary is greater than 70000.
select max(salary) ,d.department_name from employees e join departments d
on e.department_id= d.department_id
group by department_name
having max(salary) > 70000;

-- Q89. Find cities having at least 3 employees with salary above 60000.

select count(*),employee_city  from employees 
where salary > 60000
group by employee_city
having count(*) >=3;


-- Q90. Find the total number of distinct departments and distinct cities.
select distinct department_name from departments;

-- 5. Constraints, Keys & Data Integrity (91–105)

-- Q91. Create a products table with product_id as PRIMARY KEY.
   create table products (
   product_id int primary key ,
   productName varchar(50) not null);
   
-- Q92. Create a users table where email must be UNIQUE.
    create table users (
	user_id int primary key,
    userName varchar(30) not null,
    email varchar(40) unique
    );
    
-- Q93. Create an orders table where order_amount must be greater than 0 using CHECK.
    create table orders (
	order_id int primary key,
    order_date date ,
    orderAmount bigint,
    check (orderAmount>0));
    
-- Q94. Create a customers table where customer_name cannot be NULL.
    create table customers(
     customer_id int primary key,
     customerName varchar(30) not null);
     
-- Q95. Create a table with a DEFAULT status value of 'Active'.
      create table customer(
      customer_lastname varchar(20) default "active",
     customer_id int ,
     customerName varchar(30) not null);
     
-- SQL Practice Bank • Page 3

-- Q96. Insert a row that uses the DEFAULT value.
    insert into customer(customer_id,customerName) values
    (101,"abhinav"),
    (102,"uday");
 
-- Q97. Attempt to insert a duplicate PRIMARY KEY and explain which constraint is violated.
   insert into customers values 
   (11,"asd"),
   (12,"qwe"),
   (12,"qwe");   -- the primary key constraint is violated 
   
-- Q98. Attempt to insert a duplicate UNIQUE email and explain which constraint is violated.
    insert into users values
    (12,"uday","abhinav"),
    (13,"abhi","abhinav");   -- unique key constraint is violated 
    
-- Q99. Create employees and departments with a FOREIGN KEY relationship.
     create table dept(
     dept_id int primary key,
     dept_name varchar(40),
    location varchar(40));
     
     
     create table emp (
     emp_id int primary key,
     emp_name varchar(30),
     dept_id int ,
     emp_age int ,
     foreign key (dept_id) references dept(dept_id));
     
-- Q100. Insert valid parent and child records respecting the FOREIGN KEY.
     insert into dept values
     (123,"ds","hyd"),
     (124,"ise","hyd");
     
     insert into emp values 
      (12,"hya",123,20),
	  (13,"hyashezu",124,19);

-- Q101. Attempt to insert an employee with a department_id that does not exist.

insert into emp values 
      (16,"hya",123,20),
	  (15,"hyashezu",125,19);
-- Q102. Add a CHECK constraint to allow age only between 18 and 60.
      alter table emp add constraint emp_age  check(emp_age > 18);

-- Q103. Create a composite PRIMARY KEY using two columns.
   alter table customer add constraint primary key (customer_id,customerName);
   
-- Q104. Create an attendance table where employee_id and attendance_date together form a composite key.
      create table attendence (
       employee_id int ,
       attendence_date date, 
       emp_name varchar(40) not null,
       primary key (employee_id,attendence_date));
       
-- Q105. Create a table with a named constraint and then identify its purpose.
		create table abhi(
		id int, 
		cons_name varchar(30),
		salary int ,
		constraint min_sal check (salary>20000) );

		insert into abhi values (1234,"qwer",2000);

-- 6. JOINs Including Self Join (106–135)
-- Q106. Display employee_name and department_name using an INNER JOIN.
    select e.employee_name ,d.department_name 
    from employees as e
    inner join departments as d
    on e.department_id=d.department_id;
    
-- Q107. Display employee_name, salary, department_name, and location using a JOIN.
    select e.employee_name ,d.department_name ,e.salary,d.location
    from employees as e
    inner join departments as d
    on e.department_id=d.department_id;
    
-- Q108. Find employees working in the Data Science department using a JOIN.
select e.* , d.department_name from employees e
inner join departments d
on e.department_id=d.department_id 
where d.department_name ="hr";

-- Q109. Find employees working in departments located in Hyderabad.
select e.* , d.department_name from employees e
inner join departments d
on e.department_id=d.department_id 
where location ="hyderabad";

-- Q110. Display all employees even if they do not belong to any department.
select e.* from employees e 
left join departments d
on e.department_id=d.department_id;

-- Q111. Display all departments even if they have no employees.
select d.* from employees e 
right join departments d
on e.department_id=d.department_id;

-- Q112. Find departments that currently have no employees.
	select d.department_name from employees e 
	left join departments d
	on e.department_id=d.department_id
    where e.department_id is null;
    
-- Q113. Find employees who do not have a matching department.
    select e.employee_name from employees e 
	left join departments d
	on e.department_id=d.department_id
    where d.department_id is null;
    
-- Q114. Find the number of employees in each department using JOIN and GROUP BY.
select count(*),department_name from employees e
inner join departments d
on e.department_id=d.department_id
group by d.department_name;

-- Q115. Find the average salary in each department using JOIN and GROUP BY.
select avg(salary) as avg_sal ,department_name from employees e
inner join departments d
on e.department_id=d.department_id
group by d.department_name;

-- Q116. Display each department with employee count including departments with zero employees.
   select count(*),d.department_name from employees e 
	right join departments d
	on e.department_id=d.department_id
    group by d.department_name;
    
-- Q117. Display each department with total salary including departments with zero employees.
      select sum(salary),d.department_name from employees e 
	right join departments d
	on e.department_id=d.department_id
    group by d.department_name;
    
-- Q118. Join departments with projects and display department_name and project_name.

		INSERT INTO projects (project_id, project_name, department_id, budget) VALUES
		(201, 'Cloud Infrastructure Upgrade', 100, 3000000.00),
		(202, 'CRM Implementation', 101, 2000000.00),
		(203, 'Employee Engagement Portal', 102, 1500000.00),
		(204, 'Data Center Expansion', 103, 3000000.00),
		(205, 'Financial Risk Analysis', 104, 2500000.00),
		(206, 'Sales Forecasting Tool', 110, 2000000.00),
		(207, 'HR Payroll Automation', 111, 1500000.00),
		(208, 'AI Research Lab', 112, 3000000.00),
		(209, 'Customer Insights Dashboard', 113, 2000000.00),
		(210, 'Tax Compliance System', 114, 2500000.00),
		(211, 'Recruitment Analytics', 115, 1500000.00),
		(212, 'IoT Integration Project', 116, 3000000.00),
		(216, 'Budget Optimization Suite', 120, 2500000.00);
        
         select p.project_name ,d.department_name 
    from projects as p
    inner join departments as d
    on p.department_id=d.department_id;

-- Q119. Display employees, department names, and project names using appropriate joins.
       select e.employee_name, p.project_name ,d.department_name 
       from employees e
    inner join projects as p
    on e.department_id=p.department_id
    inner join departments as d
    on e.department_id=d.department_id;
    
-- Q120. Find departments that have at least one project.
		select department_name from departments d
		inner join projects p
		on p.department_id=d.department_id;
        
-- Q121. Find departments that have no projects.
    select department_name from departments d
	left join projects p
	on p.department_id=d.department_id
    where p.department_id is null;
    
-- Q122. Create an employee-manager relationship using manager_id in the employees table.
   alter table employees add column manager_id int ;
    UPDATE employees SET manager_id = 4 WHERE employee_id = 2;
	UPDATE employees SET manager_id = 2 WHERE employee_id = 5;
	UPDATE employees SET manager_id = 4 WHERE employee_id = 6; 
	UPDATE employees SET manager_id = 2 WHERE employee_id = 7; 

-- Q123. Using a SELF JOIN, display employee name and manager name.
    select e.employee_name ,m.manager_id from employees e
	join  employees m;
    
-- Q124. Using a SELF JOIN, display only employees who have managers.
    select distinct e.employee_name ,m.manager_id from employees e
	join  employees m
    where m.manager_id is not null;
    
-- Q125. Using a SELF JOIN, display employees who do not have managers.
    select distinct e.employee_name ,m.manager_id from employees e
	join  employees m
    where m.manager_id is  null;
    
-- Q126. Find all managers who manage at least one employee.
    select distinct e.employee_name ,m.manager_id  from employees m
	right join  employees e
    on e.employee_id =m.employee_id
    where m.manager_id is not null;
    
-- Q127. Count the number of employees reporting to each manager.
select   m.manager_id,count(e.employee_id) as emp_count from employees e
join employees m
on e.employee_id =m.employee_id
group by m.manager_id;

-- Q128. Find managers who manage more than 3 employees.
select   m.manager_id,count(e.employee_id) as emp_count from employees e
join employees m
on e.employee_id =m.employee_id
group by m.manager_id
having emp_count>3;

-- Q129. Display employee, manager, and employee salary using a SELF JOIN.
     select m.employee_name ,m.manager_id ,m.salary from employees m
	inner join  employees e
    on e.employee_id = m.employee_id;
    
-- Q130. Find employees whose salary is greater than their manager's salary.
select e.employee_name , m.manager_id from employees e
inner join employees m
on e.employee_id = m.employee_id
where e.salary >  m.salary ;

-- Q131. Find employees who work in the same department as their manager.
   select e.employee_name , m.manager_id from employees e
	inner join employees m
	on e.employee_id = m.employee_id
	where e.department_id = m.department_id ;
    
-- Q132. Use a LEFT JOIN to find unmatched rows between employees and departments.
select e.*,d.* from employees e
left join departments d
on e.department_id=d.department_id
where  d.department_id is null;
-- Q133. Use multiple JOINs to display employee, department, and project information.
    select e.*,d.* ,p.*from employees e
	join departments d
	on e.department_id=d.department_id
	join projects p
	on e.department_id=p.department_id;

-- Q134. Find the total project budget for each department.
select sum(p.budget) as total_budget ,d.department_name from projects p
inner join departments d
on p.department_id = d.department_id
group by department_name;

-- Q135. Find departments whose total project budget is greater than their department budget.
   select sum(p.budget) as total_budget ,d.department_name 
   from projects p
	inner join departments d
	on p.department_id = d.department_id
	group by department_name
    having sum(p.budget)>(select sum(budget) from departments );

-- Q136. Find employees whose salary is greater than the overall average salary.
select employee_name , salary from employees where salary > (select avg(salary) from employees);

-- Q137. Find the employee or employees with the highest salary using a subquery.
select employee_name, salary from employees where salary=(select max(salary) from employees) ;

-- Q138. Find the employee or employees with the lowest salary using a subquery.
select employee_name, salary from employees where salary=(select min(salary) from employees) ;

-- Q139. Find employees who earn the same salary as Alice.
select employee_name, salary from employees where salary=(select salary from employees where employee_name ='alter singh') ;

-- Q140. Find employees who earn more than Alice.
select employee_name, salary from employees where salary>(select salary from employees where employee_name ='alter singh') ;

-- Q141. Find employees working in the same department as Alice.
select employee_name , department_id from employees
where department_id = 
(select department_id from employees 
where employee_name ='arjun singh');

-- Q142. Find employees whose salary is greater than the average salary of their department.
select employee_name,salary from employees e where salary >
(select avg(salary)from employees  where department_id = e.department_id) ;

-- Q143. Find employees whose salary is less than the average salary of their department.
select employee_name,salary from employees e where salary <
(select avg(salary)from employees  where department_id = e.department_id) ;

-- Q144. Find the department with the highest average salary using a subquery.
select department_id , avg(salary) as avg_sal from employees 
group by department_id 
having avg(salary) = (select max(dept_sal) 
from (select avg(salary) as dept_sal from employees group by department_id) as t);

-- Q145. Find departments whose average salary is greater than the company average salary.
select department_id,avg(salary) as avg_sal from employees 
group by department_id
having avg_sal > (select avg(salary) as com_sal from employees);

-- Q146. Find employees who work in departments located in Hyderabad using a subquery.
select employee_name, department_id from employees where department_id in (select department_id from employees where employee_city = "hyd");

-- Q147. Find employees who do not belong to any existing department using NOT IN or NOT EXISTS.
select employee_name from employees e
where  not exists( select department_id from departments d where d.department_id = e.department_id);

-- Q148. Find departments that have at least one employee using EXISTS.
select distinct department_id from employees e
where   exists( select department_id from departments d where d.department_id = e.department_id);

-- Q149. Find departments that have no employees using NOT EXISTS.
select distinct department_id from employees e
where not  exists( select department_id from departments d where d.department_id = e.department_id);
-- Q150. Find employees whose salary is greater than every employee in the HR department.
      select distinct (employee_name),salary from employees  where salary > all (select salary from employees where department_id = "102");
-- Q151. Find employees whose salary is greater than at least one employee in the Finance department.
   select distinct (employee_name),salary from employees  where salary > any (select salary from employees where department_id = "102");
-- Q152. Find the second-highest distinct salary using a subquery.
select  max(salary) from employees where salary < ( select max(salary) from employees);
-- Q153. Find the third-highest distinct salary using a subquery.
select max(salary) from employees where salary < (select max(salary) from employees where salary < (select max(salary) from employees));
select salary,employee_name from employees order by salary  desc limit 3 ;
-- Q154. Find employees with the second-highest distinct salary.
select  max(salary) from employees where salary < ( select max(salary) from employees);
-- Q155. Use a correlated subquery to find employees earning above their department average.
select employee_name from employees  as e where salary > (select avg(salary) from employees
where department_id =e.department_id);

-- 8. CTEs — Common Table Expressions (156–170)
-- Q156. Create a CTE containing employees whose salary is greater than 60000.
with avg_salary as 
(select avg(salary) as avg_sal, d.department_name
from employees e
join departments d
on e.department_id =d.department_id
group by department_name)
select * from avg_salary where avg_sal > 60000;
 
-- Q157. Use a CTE to calculate the company average salary and display employees earning above it.
with company_avg as 
(select  avg(salary)   as avg_sal from employees)
select  e.employee_name ,e.salary  from employees e, company_avg where  e.salary > company_avg.avg_sal ;

-- Q158. Use a CTE to calculate average salary by department.
with avg_sal as 
(select avg(salary) as avg_salary,department_id from employees group by department_id) 
select distinct d.department_name,e.avg_salary from avg_sal e
inner join departments d
on e.department_id = d.department_id ;

-- Q159. Use a CTE to find departments with average salary greater than 60000.
with avg_sal as 
(select avg(salary) as avg_salary,department_id from employees group by department_id)
select d.department_name,e.avg_salary from avg_sal e
inner join departments d
on e.department_id = d.department_id
where avg_salary > 60000;

-- Q160. Create two CTEs: one for department statistics and one for high-paying departments.
   with f_st as 
   (select department_id, avg(salary) avg_sal,max(salary) as max_sal,count(*) as total_emp from employees group by department_id)
   , high_paying as 
   (select department_id,avg_sal from f_st where avg_sal>75000)
   select department_name , h.avg_sal from high_paying h
   join departments d
   on h.department_id = d.department_id;
   
-- Q161. Use a CTE to calculate total salary by city and filter cities above a chosen threshold.
    with filters as 
	(select employee_city,sum(salary) as total_sal from employees group by employee_city)
    select employee_city , total_sal from  filters where total_sal > 157000;
    
-- Q162. Use a CTE to find the highest salary in each department.
with max_sal as 
(select max(salary)as high ,department_id from employees group by department_id)
select d.department_name,e.high from max_sal e
inner join departments d
on e.department_id = d.department_id;

-- Q163. Use a CTE to find employees earning above their department average.
with dept_avg as 
(select distinct department_id ,avg(salary) as avg_sal from employees group by department_id)
select  d.department_name,e.employee_name,e.salary,m.avg_sal from employees e 
join dept_avg m
on e.department_id = m.department_id
join departments d
on e.department_id = d.department_id
where e.salary > m.avg_sal;

-- Q164. Use a CTE to rank employees by salary.
with emp_sal as
(select employee_name,salary from employees)
select employee_name , rank() over(order by salary desc) as sal_rank from emp_sal ;

-- Q165. Use a CTE to find the top 2 highest-paid employees.
with hig_sal as
(select employee_name,salary from employees)
select employee_name , salary from hig_sal order by salary desc limit 2;

-- Q166. Use a CTE with ROW_NUMBER to find the highest-paid employee in each department.
   with ranked as 
   (select e.employee_name,d.department_name,e.salary , 
   row_number() 
   over(partition by department_name order by e.salary desc ) as rn from employees e
   join departments d
   on e.department_id = d.department_id
   )select department_name, employee_name, salary
    from ranked
    where rn =1;
    
-- Q167. Use a CTE with DENSE_RANK to find the second-highest salary in each department.
   with ranked as 
   (select e.employee_name,d.department_name,e.salary , 
   dense_rank() 
   over(partition by department_name order by e.salary desc ) as rn from employees e
   join departments d
   on e.department_id = d.department_id
   )select department_name, employee_name, salary
    from ranked
    where rn =2; 
-- Q168. Create a CTE that joins employees and departments, then filter the result.
with emp as 
(select e.employee_id,e.employee_name,e.salary,e.department_id,e.employee_city , e.email,e.hire_date,
d.department_name,d.location,d.budget from employees e
join departments d
on e.department_id=d.department_id )
select * from emp ;
-- Q169. Create a CTE containing departments with employee counts and filter departments with more than 3
-- employees.
WITH dept_counts AS (
    SELECT department_id,
           COUNT(*) AS emp_count
    FROM employees
    GROUP BY department_id
)
SELECT d.department_name, dept_counts.emp_count
FROM dept_counts
JOIN departments d
  ON dept_counts.department_id = d.department_id
WHERE dept_counts.emp_count > 3;

-- Q170. Create multiple dependent CTEs where the second CTE uses the first CTE.
WITH dept_stats AS (
    SELECT department_id,
           AVG(salary) AS avg_salary,
           COUNT(*) AS emp_count
    FROM employees
    GROUP BY department_id
),
high_pay_depts AS (
    SELECT department_id, avg_salary
    FROM dept_stats
    WHERE avg_salary > 75000
)
SELECT d.department_name, h.avg_salary
FROM high_pay_depts h
JOIN departments d
  ON h.department_id = d.department_id;

-- 9. Window Functions (171–180)

-- q171. assign a unique row number to all employees ordered by salary descending
select employee_id, employee_name, salary,
       row_number() over(order by salary desc) as rn
from employees;

-- q172. assign a row number to employees within each department ordered by salary descending
select department_id, employee_id, employee_name, salary,
       row_number() over(partition by department_id order by salary desc) as rn
from employees;

-- q173. rank employees by salary using rank()
select employee_id, employee_name, salary,
       rank() over(order by salary desc) as rnk
from employees;

-- q174. rank employees by salary using dense_rank()
select employee_id, employee_name, salary,
       dense_rank() over(order by salary desc) as drnk
from employees;

-- q175. compare row_number, rank, and dense_rank on duplicate salary values
select employee_id, employee_name, salary,
       row_number() over(order by salary desc) as rn,
       rank() over(order by salary desc) as rnk,
       dense_rank() over(order by salary desc) as drnk
from employees;

-- q176. display the company average salary beside every employee using avg() over()
select employee_id, employee_name, salary,
       avg(salary) over() as company_avg
from employees;

-- q177. display the department average salary beside every employee using partition by
select department_id, employee_id, employee_name, salary,
       avg(salary) over(partition by department_id) as dept_avg
from employees;

-- q178. calculate a running total of salary ordered by hire_date
select employee_id, employee_name, hire_date, salary,
       sum(salary) over(order by hire_date) as running_total
from employees;

-- q179. use lag() to display the previous employee's salary when ordered by hire_date
select employee_id, employee_name, hire_date, salary,
       lag(salary) over(order by hire_date) as prev_salary
from employees;

-- q180. use lead() to display the next employee's salary when ordered by hire_date
select employee_id, employee_name, hire_date, salary,
       lead(salary) over(order by hire_date) as next_salary
from employees;


-- q181. top 3 highest-paid employees in every department (include ties)
with ranked as (
    select department_id, employee_id, employee_name, salary,
           dense_rank() over(partition by department_id order by salary desc) as rnk
    from employees
)
select * from ranked where rnk <= 3;

-- q182. employee whose salary is closest to dept average
with dept_avg as (
    select department_id, employee_id, employee_name, salary,
           avg(salary) over(partition by department_id) as dept_avg
    from employees
)
select department_id, employee_id, employee_name, salary, dept_avg
from dept_avg
order by abs(salary - dept_avg)
limit 1;


-- q183. difference between highest and second-highest distinct salary per dept
with ranked as (
    select department_id, salary,
           dense_rank() over(partition by department_id order by salary desc) as rnk
    from employees
)
select department_id,
       max(case when rnk=1 then salary end) -
       max(case when rnk=2 then salary end) as diff
from ranked
group by department_id;

-- q184. employees earning above manager and dept avg > company avg
with company_avg as (
    select avg(salary) as comp_avg from employees
),
dept_avg as (
    select department_id, avg(salary) as dept_avg from employees group by department_id
)
select e.employee_id, e.employee_name, e.salary, d.department_name
from employees e
join employees m on e.manager_id = m.employee_id
join dept_avg da on e.department_id = da.department_id
join company_avg ca on 1=1
join departments d on e.department_id = d.department_id
where e.salary > m.salary and da.dept_avg > ca.comp_avg;

-- q185. first and most recent hire in each dept
with ranked as (
    select department_id, employee_id, employee_name, hire_date,
           row_number() over(partition by department_id order by hire_date asc) as first_hire,
           row_number() over(partition by department_id order by hire_date desc) as last_hire
    from employees
)
select * from ranked where first_hire=1 or last_hire=1;

-- q186. departments where every employee earns > 50000
select department_id
from employees
group by department_id
having min(salary) > 50000;

-- q187. departments where >=70% employees earn above company avg
with comp_avg as (
    select avg(salary) as comp_avg from employees
)
select department_id
from employees, comp_avg
group by department_id, comp_avg
having sum(case when salary > comp_avg.comp_avg then 1 else 0 end)*1.0/count(*) >= 0.7;

-- q188. longest consecutive hiring-date gap
select employee_id, employee_name, hire_date,
       hire_date - lag(hire_date) over(order by hire_date) as gap
from employees
order by gap desc
limit 1 ;

-- q189. employees whose salary increased vs previous in dept
select department_id, employee_id, employee_name, salary,
       lag(salary) over(partition by department_id order by hire_date) as prev_salary
from employees
where salary > lag(salary) over(partition by department_id order by hire_date);

-- q190. department with largest salary inequality
select department_id, max(salary)-min(salary) as diff
from employees
group by department_id
order by diff desc
limit 1 ;

-- q191. employees sharing salary with another in same dept
select employee_id, employee_name, department_id, salary
from employees
where salary in (
    select salary from employees e2
    where e2.department_id = employees.department_id
    group by salary
    having count(*) > 1
);

-- q192. third-highest distinct salary in each dept
with ranked as (
    select department_id, salary,
           dense_rank() over(partition by department_id order by salary desc) as rnk
    from employees
)
select e.employee_id, e.employee_name, e.department_id, e.salary
from employees e
join ranked r on e.department_id=r.department_id and e.salary=r.salary
where r.rnk=3;

-- q193. departments where total salary > budget
with dept_salary as (
    select department_id, sum(salary) as total_sal from employees group by department_id
)
select d.department_name, ds.total_sal, d.budget, ds.total_sal - d.budget as diff
from dept_salary ds
join departments d on ds.department_id=d.department_id
where ds.total_sal > d.budget;

-- q194. employees in depts with no projects but above dept avg
with dept_avg as (
    select department_id, avg(salary) as dept_avg from employees group by department_id
)
select e.employee_id, e.employee_name, e.salary
from employees e
join dept_avg da on e.department_id=da.department_id
where e.salary > da.dept_avg
  and not exists (select 1 from projects p where p.department_id=e.department_id);

-- q195. one row per dept: highest, lowest, avg
select d.department_id,
       max(case when e.salary = (select max(salary) from employees e2 where e2.department_id = e.department_id) 
                then e.employee_name end) as highest_emp,
       max(case when e.salary = (select min(salary) from employees e2 where e2.department_id = e.department_id) 
                then e.employee_name end) as lowest_emp,
       avg(e.salary) as dept_avg
from employees e
join departments d on e.department_id = d.department_id
group by d.department_id;


-- q196. employees in top 20% salaries within dept
select department_id, employee_id, employee_name, salary
from (
    select department_id, employee_id, employee_name, salary,
           ntile(5) over(partition by department_id order by salary desc) as bucket
    from employees
) t
where bucket=1;

-- q197. median salary in each dept (generic row_number approach)
with ranked as (
    select department_id, salary,
           row_number() over(partition by department_id order by salary) as rn,
           count(*) over(partition by department_id) as cnt
    from employees
)
select department_id, salary
from ranked
where rn in (cnt/2, cnt/2+1);

-- q198. employees whose salary > avg of all hired before them
select employee_id, employee_name, hire_date, salary
from (
    select employee_id, employee_name, hire_date, salary,
           avg(salary) over(order by hire_date rows between unbounded preceding and 1 preceding) as prev_avg
    from employees
) t
where salary > prev_avg;

-- q199. managers whose reports earn more collectively
select m.employee_id, m.employee_name, m.salary,
       sum(e.salary) as reports_total,
       sum(e.salary)-m.salary as diff
from employees m
join employees e on e.manager_id=m.employee_id
group by m.employee_id, m.employee_name, m.salary
having sum(e.salary) > m.salary;

-- q200. report with multiple window functions
select employee_id, employee_name, department_id, salary,
       rank() over(order by salary desc) as company_rank,
       rank() over(partition by department_id order by salary desc) as dept_rank,
       avg(salary) over(partition by department_id) as dept_avg,
       salary - avg(salary) over(partition by department_id) as diff_from_dept_avg,
       lag(salary) over(order by hire_date) as prev_salary,
       lead(salary) over(order by hire_date) as next_salary
from employees;






