use companydb
create table employ01(
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 18),
    Department VARCHAR(30) DEFAULT 'Not Assigned',
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    City VARCHAR(30),
    Joining_Date DATE
);
select*from employ01;
INSERT INTO Employ01
(Employee_ID, Employee_Name, Age, Department, Salary, City, Joining_Date)
VALUES
(101, 'Arun', 25, 'IT', 45000, 'Chennai', '2022-01-15'),
(102, 'Priya', 28, 'HR', 35000, 'Bangalore', '2021-03-10'),
(103, 'Kumar', 32, 'Finance', 50000, 'Chennai', '2020-06-20'),
(104, 'Divya', 24, 'IT', 40000, 'Coimbatore', '2023-02-12'),
(105, 'Rahul', 30, 'Sales', 32000, 'Chennai', '2022-07-18'),
(106, 'Sneha', 27, 'Marketing', 38000, 'Madurai', '2021-09-25'),
(107, 'Vijay', 35, 'IT', 60000, 'Chennai', '2019-04-15'),
(108, 'Meena', 29, 'HR', 42000, 'Bangalore', '2020-11-05'),
(109, 'Ajay', 26, 'Finance', 33000, 'Chennai', '2023-05-10'),
(110, 'Karthik', 31, 'Sales', 28000, 'Salem', '2022-12-01');
update employ01 set salary = 87500 where employee_id=105;
delete from employ01 where employee_id=110;
select * from employ01 where salary>30000;
select *from employ01;
select * from employ01 where department='it' and city='chennai';
select * from employ01 order by salary desc;
SELECT Department, COUNT(*) AS Total_Employ01 FROM Employ01 GROUP BY Department;
SELECT min(salary) from employ01;
select max(salary) from employ01;
select avg(salary) from employ01;
select min(salary),max(salary),avg(salary) from employ01;
select department, avg(salary) from employ01 group by department having avg (salary) >35000;
select * from employ01 order by salary desc limit 3;
select department,min(salary)as total_salary from employ01 group by department;
select department,min(salary)as total_salary from employ01 group by department having min(salary)>30000;
select department,min(salary)as total_salary from employ01 group by department having min(salary)>40000;
select upper(employee_name) as result from employ01;
select lower(employee_name) as result from employ01;
select upper(employee_name) from employ01;
select length(employee_name) from employ01;
select length(department) as result from employ01;
select concat(employee_name,' ',department) as result from employ01;
select substring(employee_name,1,3)as result from employ01;
select trim(employee_name)  as result from employ01;
select left(employee_name,3) from employ01;
select right(department,3) from employ01;
select replace(employee_name,'a','j')as result from employ01;
select reverse(employee_name)as resultf from employ01;
select repeat(employee_name,3)as result from employ01;
select insert('data base',5,5,'make')as result;
select insert('database',4,3,'make')as result;
select locate('r',employee_name) as result from employ01;
select lpad(employee_name,6,3)as result from employ01;
select  rpad(employee_name,6,3)as result from employ01;
select format(salary,5) as result from employ01;

