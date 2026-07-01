-- TASK :
-- LOGICAL OPERATORS
-- AND Operator:

-- 1. WAQTD (Write a Query To Display) details of the employees who are earning a salary more than 300 in department number 20.
select * from employees where sal>300 and dept_no=20;
-- 2. WAQTD names of the employees along with their salaries who are earning more than 1200 and were hired before 1982.
select ename, sal from employees where sal>1200 and hiredate<'1982-01-01';
-- 3. WAQTD details of the employees who are earning a salary more than 1000 and belong to department number 20.
select * from employees where sal>1000 and dept_no=20;
-- 4. WAQTD details of the employees who were hired after March 1981, earning more than 1100 and working in department number 20.
select * from employees where (hiredate>'1981-03-01') and (sal>1100) and (dept_no=20);
-- 5. WAQTD details of the employees who are earning more than 1000 but less than 2200.
select * from employees where sal > 1000 and sal < 2200;
-- WAQTD names of the employees who were hired after 1980 but before 1982 and are working in department number 10.
select * from employees where (hiredate>'1980-12-31' and hiredate<'1982-01-01') and (dept_no=10);
-- -------------------------------------------------------------------------------------------------
-- OR Operator:

-- 1. WAQTD details of the employees who are working in department number 10 or 30.
select * from employees where dept_no=10 or dept_no=30;
-- 2. WAQTD names and department numbers of the employees who are working as a salesman or analyst.
select ename, dept_no from employees where job='SALESMAN' or job='ANALYST';
-- 3. WAQTD details of the employees who are earning more than 2000 or working in department number 30.
select * from employees where sal>2000 or dept_no=30;
-- --------------------------------------------------------------------------------------------
-- NOT Operator

-- 1. WAQTD details of the employees who are not working in department number 20.
select * from employees where not dept_no=20;
-- 2. WAQTD details of the employees not  working as a manager in department number 20.
select * from employees where not (job='MANAGER' and dept_no=20);
-- 3. WAQTD name, designation, and department number of employees who are working as a clerk in department number 20 or 30.
select ename, job, dept_no from employees where job='CLERK' and (dept_no=20 or dept_no=30);
-- 4. WAQTD details of the employees who are working as a clerk or manager in department number 10 or 20.
select * from employees where (job='CLERK' or job='MANAGER') and (dept_no=10 or dept_no=20);
-- 5. WAQTD details of the employees working as a manager, analyst, or salesman in department numbers 10, 20, or 30 and hired after 1980 but before 1988.

select * from employees where (job='MANAGER' or job='ANALYST' or job='SALESMAN') and (dept_no=10 or dept_no=20 or dept_no=30) and (hiredate > '1980-12-31' and hiredate < '1988-01-01');
-- 6. WAQTD details of employees working as Clerk, Manager, Salesman, President or Analyst.
select * from employees where job in ('CLERK','MANAGER','SALESMAN','PRESIDENT','ANALYST');
-- 7. WAQTD details of employees working in Departments 10, 20, 30 and 40.
select * from employees where dept_no in (10,20,30,40);
-- --------------------------------------------------------------------------------------------------

-- SPECIAL OPERATORS :

-- IN Operator Examples


-- 1. WAQTD details of employees working in Departments 10, 20, 30 and 40.
select * from employees where dept_no in (10,20,30,40);
-- 2. WAQTD names of employees hired after 1980 in Department 10 or 20.
select ename from employees where hiredate>'1980-12-31' and dept_no in (10,20);
-- 3. WAQTD details of employees working as Analyst or President in Department 10 or 20.
select * from employees where job in ('ANALYST','PRESIDENT') and dept_no in (10,20);
-- 4. WAQTD details of employees working in Departments 10, 20 or 30 and earning salary 3000, 2450, 1300, 1500 or 1600.
select * from employees where dept_no in (10,20,30) and sal in (3000,2450,1300,1500,1600);
-- -----------------------------------------------------------------------------------------------------------

-- NOT IN Operator

-- 1. WAQTD details of employees who are not working as Manager or Clerk in Departments 10 and 20.
select * from employees where job not in ('MANAGER','CLERK') and dept_no not in (10,20);
-- 2. WAQTD names of employees hired after 1980 and not in Department 10 or 20.
select ename from employees where hiredate>'1980-12-31' and dept_no not in (10,20);
-- ----------------------------------------------------------------------------------------------------------

-- BETWEEN Operator

-- 1. WAQTD details of employees earning salary between 1000 and 3000.
select * from employees where sal between 1000 and 3000;
-- 2. WAQTD details of employees hired between 1981 and 1986.
select * from employees where hiredate between '1981-01-01' and '1986-12-31';
-- 3. WAQTD Employee Name and Salary of employees earning salary in the range 1000 to 3000.
select ename, sal from employees where sal between 1000 and 3000;
-- 4. WAQTD details of employees hired in the range 1982 to 1987.
select * from employees where hiredate between '1982-01-01' and '1987-12-31';
-- 5. WAQTD details of employees hired between 1982 and 1986 and earning salary in the range 1300 to 3000.
select * from employees where hiredate between '1982-01-01' and '1986-12-31' and sal between 1300 and 3000;
-- -------------------------------------------------------------------------------------------------------
-- NOT BETWEEN Operator

-- 1. WAQTD details of employees not earning salary in the range 1000 to 3000.
select * from employees where sal not between 1000 and 3000;

-- 2. WAQTD details of employees who were hired in the range 1981 to 1987, not earning salary in the range 2300 to 5000, working as Salesman, Analyst, Clerk or Manager, and belonging to Departments 10, 20 or 30.

select * from employees where hiredate > '1981-01-01' and hiredate < '1987-12-31' and sal not between 2300 and 5000 and job in ('SALESMAN', 'ANALYST', 'CLERK', 'MANAGER') and dept_no in (10, 20, 30);


-- -----------------------------------------------------------------------------------------------
-- IS NULL, IS NOT NULL

-- 1. WAQTD details of employees who are not earning commission.
select * from employees where comm is null;
-- 2. WAQTD details of employees who are not having a Manager.
select * from employees where mgr is null;
-- 3. WAQTD names of employees who are earning commission.
select ename from employees where comm is not null;

-- -----------------------------------------------------------------------------------------------

-- LIKE Operator Questions

-- 1. WAQTD details of the employees whose name contains character 'A' at the 2nd position.
select * from employees where ename like '_A%';
-- 2. WAQTD names and salaries of the employees whose name contains character 'L' at the 2nd position.
select ename, sal from employees where ename like '_L%';
-- 3. WAQTD details of the employees whose names are ending with character 'S'.
select * from employees where ename like '%S';
-- 4. WAQTD details of the employees whose names contain character 'A' exactly two times.
select * from employees where ename like '%A%A%';
-- 5. WAQTD details of employees whose second character is 'A'.
select * from employees where ename like '_A%';
-- 6. WAQTD names of employees whose third character is 'R'.
select ename from employees where ename like '__R%';
-- 7. WAQTD details of employees whose first character is 'S' and second character is 'M'.
select * from employees where ename like 'SM%';
-- 8. WAQTD names of employees whose last character is 'N' and second last character is 'O'.
select ename from employees where ename like '%ON';
-- 9. WAQTD employees whose fourth character is 'T'.
select * from employees where ename like '___T%';
-- 10. WAQTD employees whose fifth character is 'H'.
select * from employees where ename like '____H%';
-- 11. WAQTD employees whose names contain 'A' but do not end with 'A'.
select * from employees where ename like '%A%' and ename not like '%A';
-- 12. WAQTD employees whose salary contains exactly 4 digits.
select * from employees where sal like '____';
-- ----------------------------------------------------------------------------------------------

-- NOT LIKE Operator Questions

-- 5. WAQTD names of the employees whose name does not contain character 'A'.
select ename from employees where ename not like '%A%';
-- 6. WAQTD details of the employees whose name contains character 'A' or character 'E'.
select * from employees where ename like '%A%' or ename like '%E%';
-- 7. WAQTD details of the employees whose name contains the percentage (%) symbol.
select * from employees where ename like '%\%%' escape '\';

-- ----------------------------------------------------------------------------------------------
-- Assignment on Special Operators :


-- 1. List all the employees whose commission is NULL.
select * from employees where comm is null;
-- 2. List all the employees who do not have a reporting manager.
select * from employees where mgr is null;
-- 3. List all the Salesmen in Department 30.
select * from employees where job = 'SALESMAN' and dept_no = 30;
-- 4. List all the Salesmen in Department 30 having salary greater than 1500.
select * from employees where job = 'SALESMAN' and dept_no = 30 and sal > 1500;
-- 5. List all the employees whose name starts with 'S' or 'A'.
select * from employees where ename like 'S%' or ename like 'A%';
-- 6. List all the employees except those who are working in Departments 10 and 20.
select * from employees where dept_no not in (10, 20);
-- 7. List all the employees whose name does not start with 'S'.
select * from employees where ename not like 'S%';
-- 8. List all the employees who are having reporting managers in Department 10.
select * from employees where mgr is not null and dept_no = 10;
-- 9. List all the employees whose commission is NULL and working as CLERK.
select * from employees where comm is null and job = 'CLERK';
-- 10. List all the employees who do not have a reporting manager in Department 10 or 30.
select * from employees where mgr is null and (dept_no = 10 or dept_no = 30);
-- 11. List all the Salesmen in Department 30 with salary more than 2450.
select * from employees where job = 'SALESMAN' and dept_no = 30 and sal > 2450;
-- 12. List all the Analysts in Department 20 having salary greater than 2500.
select * from employees where job = 'ANALYST' and dept_no = 20 and sal > 2500;
-- 13. List all the employees whose name starts with 'M' or 'J'.
select * from employees where ename like 'M%' or ename like 'J%';
-- 14. List all the employees along with Annual Salary, except those working in Department 30.
select *, sal * 12 as annual_salary from employees where dept_no != 30;
-- 15. List all the employees whose names do not end with 'ES' or 'R'.
select * from employees where ename not like '%ES' and ename not like '%R';
-- 16. List all the employees who are having a reporting manager in Department 10 along with a 10% hike in salary.
select *, sal + (sal * 0.10) as new_salary from employees where mgr is not null and dept_no = 10;
-- 17. Display all the employees who are SALESMAN, having 'E' as the last but one character in ENAME, and whose salary has exactly 4 digits.
select * from employees where job = 'SALESMAN' and ename like '%E_' and sal like '____';
-- 18. Display all the employees who joined after the year 1981.
select * from employees where hiredate > '1981-12-31';
-- 19. Display all the employees who joined in the month of February.
select * from employees where hiredate like '____-02-%';
-- 20.List all the employees who are not working as MANAGER or CLERK, belong to Departments 10 or 20, and have a salary between 1000 and 3000.
select * from employees where job not in ('MANAGER', 'CLERK') and dept_no in (10, 20) and sal between 1000 and 3000;
