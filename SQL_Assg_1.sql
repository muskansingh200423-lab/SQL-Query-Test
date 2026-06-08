create database SQL_Assg_1;
use SQL_Assg_1;

--create a table named employees.
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary decimal(10,2),
    experience INT,
    city VARCHAR(50),
    project_name VARCHAR(50),
    project_status VARCHAR(20)
);

select * from employees;


INSERT INTO employees 
(emp_id, emp_name, department, salary, experience, city, project_name, project_status)
VALUES
(101, 'Amit', 'IT', 60000, 3, 'Nagpur', 'Alpha', 'Completed'),
(102, 'Sneha', 'HR', 45000, 2, 'Pune', 'Beta', 'Ongoing'),
(103, 'Rahul', 'IT', 75000, 5, 'Mumbai', 'Gamma', 'Completed'),
(104, 'Priya', 'Finance', 50000, 4, 'Nagpur', 'Alpha', 'Ongoing'),
(105, 'Karan', 'IT', 80000, 6, 'Bangalore', 'Delta', 'Completed'),
(106, 'Neha', 'HR', 48000, 3, 'Pune', 'Beta', 'Completed'),
(107, 'Arjun', 'Finance', 52000, 4, 'Mumbai', 'Gamma', 'Ongoing'),
(108, 'Pooja', 'IT', 72000, 5, 'Nagpur', 'Alpha', 'Completed'),
(109, 'Riya', 'HR', 46000, 2, 'Delhi', 'Delta', 'Ongoing'),
(110, 'Mohit', 'IT', 67000, 4, 'Pune', 'Beta', 'Completed'),
(111, 'Anjali', 'Finance', 53000, 3, 'Nagpur', 'Gamma', 'Completed'),
(112, 'Vikram', 'IT', 78000, 6, 'Mumbai', 'Delta', 'Ongoing');

select * from employees;
--update salary of amit to 70000.
Update employees
set salary=70000
where emp_name='Amit';

select * from employees;
--change project status of beta project to completed.
Update employees
set project_status='completed'
where project_name='Beta';

select * from employees;
--delete employee whose emp_id is 109.
delete from employees
where emp_id=109;

select * from employees;
--show employees with salary greater than 70000.
select * from employees
where salary>70000;

--find employees from Nagpur city.
select * from employees
where city='nagpur';

--count total employees in each department.
select department,count(*)as total_employees from employees
group by department;

--find total salary of IT department.
select sum(salary)as total_IT_salary from employees
where department='IT';

--total average salary city wise.
select city,avg(salary)as average_salary from employees
group by city;

--find top 3 highest paidd employees.
select top(3) * from employees
order by salary desc;

--employees working on completed projects and having experience more than 4 years.
select * from employees
where project_status='completed' and experience>4;

--find employees not belonging to HR department.
select * from employees
where department not in ('HR');
