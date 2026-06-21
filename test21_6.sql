-- DU LIEU
-- Bang phong ban
create table departments(
   department_id int primary key,
   department_name varchar(50)
);
insert into departments values
(1,'IT'),
(2,'HR'),
(3,'Marketing'),
(4,'Finance');

-- Bang nhan vien
create table employees(
   employee_id int primary key,
   full_name varchar(100),
   gender varchar(10),
   salary decimal(10,2),
   hire_date date,
   department_id int,
   foreign key(department_id)
   references departments(department_id)
);
insert into employees values
(1,'Nguyen Van An','Male',15000000,'2024-03-15',1),
(2,'Tran Thi Binh','Female',12000000,'2023-08-10',2),
(3,'Le Van Cuong','Male',18000000,'2025-01-20',1),
(4,'Pham Thi Dung','Female',14000000,'2022-11-01',3),
(5,'Hoang Van Em','Male',10000000,'2024-06-15',1),
(6,'Nguyen Thi Giang','Female',16000000,'2025-03-10',2),
(7,'Do Van Hung','Male',9000000,'2024-01-10',4),
(8,'Le Thi Hoa','Female',22000000,'2023-12-01',3),
(9,'Tran Van Khoa','Male',17000000,'2025-04-20',1),
(10,'Pham Thi Lan','Female',11000000,'2024-08-15',2);


-- Cau 1: hien thi id, ten, luong thang
select employee_id as `Employee ID`, full_name as `Employee Name`, salary as `Monthly Salary`
from employees;

-- Cau 2: hien thi ten va luong nam
select full_name, salary * 12 as `Annual Salary`
from employees;

-- Cau 3: hien thi ten va ngay vao lam
select full_name as Name, hire_date as `Start Date`
from employees;

-- Cau 4: dem tong so nhan vien
select count(*) as total_employee
from employees;

-- Cau 5: tinh tong quy luong
select sum(salary) as total_salary
from employees;

-- Cau 6: tinh luong trung binh
select avg(salary) as avg_salary
from employees;

-- Cau 7: tim luong cao nhat
select max(salary) as max_salary
from employees;

-- Cau 8: tim luong thap nhat
select min(salary) as min_salary
from employees;

-- Cau 9: hien thi tong hop so luong, tong luong, luong tb, cao nhat, thap nhat
select 
	count(*) as total_employee,
    sum(salary) as total_salary,
    avg(salary) as avg_salary,
    max(salary) as max_salary,
    min(salary) as min_salary
from employees;

-- Cau 10: dem so nhan vien tung phong ban
select department_id, count(*) as total_employee
from employees
group by department_id;

-- Cau 11: tinh tong luong tung phong ban
select department_id, sum(salary) as total_salary
from employees
group by department_id;

-- Cau 12: tinh luong trung binh tung phong ban
select department_id, avg(salary) as avg_salary
from employees
group by department_id;

-- Cau 13: tim luong cao nhat tung phong ban
select department_id, max(salary) as max_salary
from employees
group by department_id;

-- Cau 14: tim luong thap nhat tung phong ban
select department_id, min(salary) as min_salary
from employees
group by department_id;

-- Cau 15: phong ban co tu 3 nhan vien tro len
select department_id, count(*) as total_employee
from employees
group by department_id
having count(*) >= 3;

-- Cau 16: phong ban co tong luong lon hon 35 trieu
select department_id, sum(salary) as total_salary
from employees
group by department_id
having sum(salary) > 35000000;

-- Cau 17: phong ban co luong trung binh lon hon 14 trieu
select department_id, avg(salary) as avg_salary
from employees
group by department_id
having avg(salary) > 14000000;

-- Cau 18: phong ban co tren 2 nhan vien va tong luong tren 30 trieu
select department_id, count(*) as total_employee, sum(salary) as total_salary
from employees
group by department_id
having count(*) > 2 and sum(salary) > 30000000;

-- Cau 19: tim nhan vien co luong cao nhat
select * from employees
where salary = (
	select max(salary) from employees);

-- Cau 20: tim nhan vien co luong thap nhat
select * from employees
where salary = (
	select min(salary) from employees);

-- Cau 21: tim nhan vien co luong lon hon luong trung binh cong ty
select * from employees
where salary > (
	select avg(salary) from employees);

-- Cau 22: tim nhan vien co luong nho hon luong trung binh cong ty
select * from employees
where salary < (
	select avg(salary) from employees);

-- Cau 23: tim nhan vien cung phong ban voi Nguyen Van An
select * from employees
where department_id = (
	select department_id from employees
    where full_name = 'Nguyen Van An');

-- Cau 24: tim nhan vien co luong bang muc luong cao nhat cong ty
select * from employees
where salary = (
	select max(salary) from employees);

-- Cau 25: hien thi ten nhan vien va ten phong ban
select e.full_name, d.department_name
from employees e
inner join departments d on d.department_id = e.department_id;

-- Cau 26: hien thi ten nhan vien, gioi tinh, ten phong ban
select e.full_name, e.gender, d.department_name
from employees e
inner join departments d on d.department_id = e.department_id;

-- Cau 27: hien thi ten, luong, phong ban, sap xep luong giam dan
select e.full_name, e.salary, d.department_name
from employees e
inner join departments d on d.department_id = e.department_id
order by e.salary desc;

-- Cau 28: dem so nhan vien theo ten phong ban
select d.department_name, count(e.employee_id) as total_employee
from departments d
inner join employees e on e.department_id = d.department_id
group by d.department_name;

-- Cau 29: hien thi nhan vien co luong cao nhat trong tung phong ban
select e.* from employees e
where e.salary = (
	select max(salary) from employees
    where department_id = e.department_id);

-- Cau 30: phong ban co luong trung binh cao hon luong trung binh toan cong ty
select department_id, avg(salary) as avg_salary
from employees
group by department_id
having avg(salary) > (
	select avg(salary) from employees);
