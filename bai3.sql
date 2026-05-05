create database bai3;
use bai3;

create table Departments (
    Department_ID int primary key auto_increment,
    Department_Name varchar(100) not null
);

create table Patients (
    Patient_ID int primary key auto_increment,
    Full_Name varchar(100),
    Department_ID int,
    foreign key (Department_ID) references Departments(Department_ID)
);

create table Invoices (
    Invoice_ID int primary key auto_increment,
    Patient_ID int,
    Amount decimal(12,2),
    foreign key (Patient_ID) references Patients(Patient_ID)
);

insert into Departments (Department_Name) values
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Oncology');

insert into Patients (Full_Name, Department_ID) values
('Nguyen Van A', 1),
('Tran Thi B', 1),
('Le Van C', 2),
('Pham Thi D', 2),
('Hoang Van E', 3),
('Do Thi F', 3),
('Nguyen Van G', 4),
('Tran Thi H', 5);

insert into Invoices (Patient_ID, Amount) values
(1, 500000),
(1, 300000),
(2, 700000),
(3, 200000),
(3, 400000),
(4, 150000),
(5, 800000),
(6, 100000),
(7, 250000),
(8, 900000);

-- Luồng dữ liệu
-- Departments → Patients → Invoices

create view Department_Revenue_View as
select 
    d.Department_Name,
    count(distinct p.Patient_ID) as Total_Patients,
    ifnull(sum(i.Amount), 0) as Total_Revenue
from Departments d
left join Patients p on d.Department_ID = p.Department_ID
left join Invoices i on p.Patient_ID = i.Patient_ID
group by d.Department_ID, d.Department_Name;

select * from Department_Revenue_View;

update Department_Revenue_View
set Total_Revenue = 999999
where Department_Name = 'Cardiology';