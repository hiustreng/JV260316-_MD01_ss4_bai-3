-- tạo bảng students
create table students(
    id serial primary key ,
    full_name varchar(100),
    gender varchar(50),
    birh_year int,
    major varchar(50),
    gpa numeric (3,2)
);
insert into students
values (1, ' Nguyễn Văn A','Nam',2002,'CNTT',3.6),
       (2,'Trần thị Bích Ngọc', 'Nữ',2001,'Kinh tế',3.2),
       (3,'Lê Quốc Cường','Nam',2003,'CNTT',2.7),
       (4,'Phạm Minh Anh','Nữ',2000,'Luật',3.9),
       (5, ' Nguyễn Văn A','Nam',2002,'CNTT',3.6),
       (6,'Lưu Đức Tài',2004,2004,'Cơ Khí',null),
       (7,'Võ Thị Hằng','Nữ',2001,'CNTT',3.0);
--1 Thêm sinh viên “Phan Hoàng Nam”, giới tính Nam, sinh năm 2003, ngành CNTT, GPA 3.8
insert into students
values (8,'Phan Hoàng Nam','Nam',2003,'CNTT',3.8);
--2 Cập nhật dữ liệu: Sinh viên “Lê Quốc Cường” vừa cải thiện học lực, cập nhật gpa = 3.4
update students
set gpa = 3.4
where full_name = 'Lê Quốc Cường';
--3 Xóa dữ liệu: Xóa tất cả sinh viên có gpa IS NULL
delete
from students s
where gpa is null;
--4 Truy vấn cơ bản: Hiển thị sinh viên ngành CNTT có gpa >= 3.0, chỉ lấy 3 kết quả đầu tiên
select s.id,s.full_name,s.major,s.gpa
from students s
order by s.major = 'CNTT' and gpa = 3.0
limit 3;
--5 Loại bỏ trùng lặp: Liệt kê danh sách ngành học duy nhất
select distinct major
from students
order by major;
--6 Sắp xếp: Hiển thị sinh viên ngành CNTT, sắp xếp giảm dần theo GPA, sau đó tăng dần theo tên
select s.full_name,major,gpa
from students s
where s.major = 'CNTT'
order by gpa desc ,s.full_name asc ;
--7 Tìm kiếm: Tìm sinh viên có tên bắt đầu bằng “Nguyễn”
select s.id,s.full_name
from students s
where s.full_name ilike'%Nguyễn%';
--8 Khoảng giá trị: Hiển thị sinh viên có năm sinh từ 2001 đến 2003
select s.full_name,s.birh_year
from students s
where birh_year between 2001 and 2003;
