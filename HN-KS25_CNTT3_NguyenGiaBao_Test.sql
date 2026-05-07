-- Tạo database và bảng
create database studentManagement;
use studentManagement;

create table Department(
DeptID varchar(5) not null primary key,
DeptName varchar(50) not null
);

create table Student(
StudentID varchar(6) not null primary key,
FullName varchar(50) not null,
Gender varchar(10),
BirthDate date not null,
DeptID varchar(5) not null,
foreign key (DeptID) references Department (DeptID)
);

create table Course(
CourseID varchar(6) not null primary key,
CourseName varchar(50) not null,
Credits int not null
);

create table Enrollment (
    StudentID varchar(6),
    CourseID varchar(6),
    Score decimal(4,2), 
    primary key (StudentID, CourseID),
    foreign key (StudentID) references Student(StudentID),
    foreign key (CourseID) references Course(CourseID)
);
-- CHÈN DỮ LIỆU VÀ THAO TÁC
insert into Department value
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

insert into Student value
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');
-- Câu 1:
create view ViewStudentBasic as
select StudentID, FullName,DeptName
from Student st 
join Department dt
on st.DeptID= dt.DeptID;

select*from ViewStudentBasic;

-- Câu 2:
alter table Student add index idxFullName(FullName);
