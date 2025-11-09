create database sqldb;
use sqldb;
create table employeedetail(
EmployeeID int auto_increment primary key,
FirstName varchar(50),
LastName varchar(50),
Salary decimal(10,2),
JoiningDate datetime,
Department Varchar(50),
Gender varchar(10)
);
desc employeedetail;
insert into employeedetail values
(1, "Vikas", "Ahlawat", 600000, "2013-02-15 11:16:28.290", "IT", "Male"),
(2, "Nikita", "Jain", 530000, "2014-01-19 17:31:07.793", "HR", "Female"),
(3, "Ashish", "Kumar", 1000000, "2014-01-19 10:05:07.793", "IT", "Male"),
(4, "Nikhil", "Sharma", 780000, "2013-04-15 11:16:28.290", "HR", "Male"),
(5, "Anish", "Ahlawat", 600700, "2013-05-15 11:16:28.290", "Payroll", "Male");


select * from employeedetail;
select FirstName from employeedetail;
select upper(FirstName) as FirstName from employeedetail;
select lower(LastName) as LastName from employeedetail;
select lower(FirstName) as FirstName from employeedetail;
select concat(FirstName,' ',LastName) as  Name from employeedetail;
select * from employeedetail where FirstName = "vikas";
select * from employeedetail where FirstName like 'a%';
select * from employeedetail where firstName like '%k%';
select * from employeedetail where firstName like '%h';
select * from employeedetail where firstName like '[a-p]%';
select * from employeedetail;
select * from employeedetail where FirstName REGEXP'^[^a-p]';
select * from employeedetail where Gender like '__le';
select * from employeedetail where firstname like'a____';
select * from employeedetail where firstname like'%[%]%';
select distinct department from employeedetail;
select max(salary) from employeedetail;
select min(salary) from employeedetail;
SELECT DATE_FORMAT(JoiningDate, '%Y/%m/%d') AS FormattedDate
FROM employeedetail;
SELECT date_format(JoiningDate, '%d %b %Y') FROM employeedetail;
SELECT date_format(JoiningDate, '%H:%i:%s') FROM employeedetail;
SELECT YEAR (JoiningDate) FROM EmployeeDetail;
select now();
SELECT UTC_TIMESTAMP(); 
SELECT FirstName, now() AS '2025-11-08', JoiningDate, timestampdiff(MONTH, JoiningDate, now()) AS '12' FROM EmployeeDetail;
SELECT FirstName, now() as '2025-11-08', JoiningDate, (now(),joiningdate) AS '365' FROM EmployeeDetail;
SELECT * FROM EmployeeDetail WHERE year(JoiningDate) = '2013'; 
SELECT * FROM EmployeeDetail WHERE month(JoiningDate) = '1'; 
SELECT * FROM EmployeeDetail WHERE JoiningDate BETWEEN '2013-01-01' AND '2013-12-01' ;
SELECT COUNT(*) FROM EmployeeDetail;
SELECT TOP '1' * FROM EmployeeDetail ;
SELECT * FROM EmployeeDetail WHERE FirstName IN('Vikas','Ashish','Nikhil');
SELECT * FROM EmployeeDetail WHERE FirstName NOT IN('Vikas','Ashish','Nikhil');
SELECT RTRIM(FirstName) AS 'vikas' FROM EmployeeDetail;
SELECT LTRIM(FirstName) AS FirstName FROM EmployeeDetail;
SELECT FirstName, CASE  WHEN Gender = 'Male' THEN 'M' WHEN Gender = 'Female' THEN 'F' END AS Gender FROM EmployeeDetail; 
SELECT 'Hello ' + firstname FROM EmployeeDetail;
SELECT * FROM EmployeeDetail WHERE Salary > 600000; 
SELECT * FROM EmployeeDetail WHERE Salary < 700000; 
SELECT * FROM EmployeeDetail WHERE Salary BETWEEN 500000 AND 600000;
SELECT top(1) Salary FROM (SELECT TOP (2) Salary FROM EmployeeDetail ORDER BY Salary DESC) T ORDER BY SalaryASC;
 




 