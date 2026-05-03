-- create database BTTH2;-- 
use BTTH2;
CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0)
);
CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) NOT NULL CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);
CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('M', 'F') NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    teacher_id int not null,
    date DATE NOT NULL,
    score DECIMAL(4,2) NULL CHECK (score BETWEEN 0 AND 10),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
     FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);
INSERT INTO teachers VALUES
(1, 'Nguyen Van A', 15000000),
(2, 'Tran Thi B', 18000000),
(3, 'Le Van C', 20000000);
INSERT INTO courses VALUES
(1, 'Database Systems', 1, 3, 2000000),
(2, 'Web Development', 2, 4, 2500000),
(3, 'Data Structures', 3, 3, 2200000),
(4, 'Machine Learning', 3, 4, 3000000),
(5, 'Operating Systems', 1, 3, 2100000),
(6, 'Cloud Computing', NULL, 4, 2800000);
INSERT INTO students VALUES
(1, 'Nguyen Van Nam', '2002-05-10', 'M'),
(2, 'Tran Thi Hoa', '2003-08-15', 'F'),
(3, 'Le Minh Tuan', '2001-12-20', 'M'),
(4, 'Pham Thi Lan', '2002-03-05', 'F'),
(5, 'Hoang Van Kien', '2001-07-11', 'M'),
(6, 'Do Thi Mai', '2003-09-22', 'F'),
(7, 'Nguyen Duc Anh', '2002-01-30', 'M'),
(8, 'Bui Thi Trang', '2001-11-09', 'F'),
(9, 'Tran Quang Huy', '2002-06-18', 'M'),
(10, 'Le Thi Thu', '2003-04-25', 'F'),
(11,'Nguyen Thanh Nga','2005-04-23','F');
INSERT INTO enrollments VALUES

(1, 1, 1, 1, '2024-01-10', 8.5),
(2, 1, 2, 1, '2024-01-12', 7.0),
(3, 2, 1, 1, '2024-01-15', 9.0),
(4, 2, 3, 2, '2024-01-18', 8.0),
(5, 3, 2, 1, '2024-01-20', 6.5),
(6, 3, 4, 2, '2024-01-22', 7.5),
(7, 4, 3, 2, '2024-01-25', 8.8),
(8, 5, 5, 3, '2024-01-26', 7.2),
(9, 6, 1, 1, '2024-01-27', 8.1),
(10, 7, 2, 1, '2024-01-28', 6.9),
(11, 8, 4, 2, '2024-01-29', 9.2),
(12, 9, 3, 2, '2024-01-30', 7.7),
(13, 10, 5, 3, '2024-02-01', 8.3),
(14, 4, 6, 3, '2024-02-02', NULL),
(15, 5, 6, 3, '2024-02-03', NULL),
(16, 2, 6, 3, '2024-02-03', 4.5);
update teachers
set salary = salary * 1.1;
-- In ra danh sách tất cả Khóa học kèm theo tên giảng viên dạy khóa đó. Đảm bảo khóa học chưa có giảng viên vẫn phải xuất hiện trong báo cáo. 
select t.id,
t.full_name,
c.course_name,
c.id
from courses as c
left join teachers as t
on c.teacher_id = t.id;
-- Tìm danh sách sinh viên sinh năm 2005
select * from students 
where date_of_birth like'2005%';
-- In ra bảng điểm của riêng môn "Lập trình Web" (Gồm: Tên SV, Mã SV, Điểm thi). Sắp xếp điểm từ cao xuống thấp.
select 
e.student_id,
s.full_name,
e.score
from enrollments as e
join students as s
on e.student_id = s.id
where course_id = 2;
-- In ra 1 báo cáo tổng hợp toàn trung tâm gồm: Tên Sinh Viên, Tên Khóa Học, và Tên Giảng Viên phụ trách khóa đó. 
select s.full_name as student,
c.course_name,
t.full_name as teacher
from enrollments as  e
left join students as s
on s.id = e.student_id
left join teachers as t
on t.id = e.teacher_id
left join courses as c
on c.id = e.course_id;
-- BTTH 3
-- Thống kê xem mỗi giảng viên đang phụ trách bao nhiêu khóa học? (Hiển thị: Tên GV, Số lượng khóa học).
select t.full_name,
count(c.teacher_id) as count_course
from courses as c
join teachers as t
on t.id = c.teacher_id
group by t.full_name;
-- Tính tổng doanh thu của mỗi khóa học mang lại?
select course_name,
sum(tuition_fee) as total_fee
from courses
group by course_name;
-- Tìm những sinh viên đăng ký từ 3 khóa học trở lên trong cùng một kỳ. In ra Tên sinh viên và Số lượng môn học.
select s.full_name,
count(e.course_id) as count_course
from enrollments as e
join students as s
on s.id = e.student_id
group by s.full_name
having count_course >= 3;
-- Đánh giá chất lượng: Liệt kê các Khóa học có Điểm trung bình của sinh viên < 5.0.
select c.course_name,e.score from enrollments as e
join courses as c
on c.id = e.course_id
where score < 5.0