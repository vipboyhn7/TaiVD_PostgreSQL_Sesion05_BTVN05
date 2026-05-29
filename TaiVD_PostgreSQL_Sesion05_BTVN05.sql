CREATE DATABASE session05;

CREATE SCHEMA btvn05;

set search_path to btvn05;

CREATE TABLE students
(
    student_id SERIAL PRIMARY KEY,
    full_name  VARCHAR(100),
    major      VARCHAR(50)
);

CREATE TABLE courses
(
    course_id   SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    credit      INT
);

CREATE TABLE enrollments
(
    student_id INT REFERENCES students (student_id),
    course_id  INT REFERENCES courses (course_id),
    score      NUMERIC(5, 2)
);


INSERT INTO students (full_name, major)
VALUES ('Vương Đắc Tài', 'Phát triển phần mềm'),
       ('Phạm Đức Toản', 'Phát triển phần mềm'),
       ('Nguyễn Anh Tuấn', 'Phát triển phần mềm'),
       ('Nguyễn Văn Tâm', 'Phát triển phần mềm'),
       ('Vũ Chiến Thắng', 'Phát triển phần mềm'),
       ('Trần Thị Bích Ngọc', 'Kinh tế'),
       ('Lê Quốc Cường', 'An toàn thông tin'),
       ('Phạm Minh Anh', 'Luật'),
       ('Đặng Hữu Trọng', 'Kinh tế'),
       ('Bùi Thị Lan', 'Ngôn ngữ Anh');

INSERT INTO courses (course_name, credit)
VALUES ('Lập trình Java 17', 3),
       ('Spring Boot Nâng Cao', 4),
       ('Cơ sở dữ liệu MySQL', 3),
       ('Frontend với Vue.js', 3),
       ('Tiếng Anh Giao Tiếp', 2),
       ('Toán Cao Cấp', 3),
       ('Thiết kế hệ thống', 3),
       ('Kỹ năng làm việc nhóm', 2),
       ('Cấu trúc dữ liệu', 3),
       ('Bảo mật Web', 3);

INSERT INTO enrollments (student_id, course_id, score)
VALUES (1, 1, 9.50),
       (1, 2, 9.00),
       (2, 2, 8.50),
       (3, 3, 8.00),
       (4, 4, 8.75),
       (5, 1, 7.50),
       (1, 5, 8.00),
       (10, 5, 9.00),
       (6, 6, 7.00),
       (7, 9, 8.50);

--1. ALIAS:
--a. Liệt kê danh sách sinh viên cùng tên môn học và điểm
--b. dùng bí danh bảng ngắn (vd. s, c, e)
--c. và bí danh cột như Tên sinh viên, Môn học, Điểm
select s.full_name   as "Tên sinh viên",
       c.course_name as "Tên môn học",
       e.score       as "Điểm"
from students s
         join enrollments e on e.student_id = s.student_id
         join courses c on e.course_id = c.course_id
order by full_name;

--2. Aggregate Functions:
--a. Tính cho từng sinh viên:
--i. Điểm trung bình
--ii. Điểm cao nhất
--iii. Điểm thấp nhất
select s.full_name  as "Tên sinh viên",
       avg(e.score) as "Điểm trung bình",
       max(e.score) as "Điểm cao nhất",
       min(e.score) as "Điểm thấp nhất"
from students s
         join enrollments e on s.student_id = e.student_id
group by s.full_name;

--3. GROUP BY / HAVING:
--a. Tìm ngành học (major) có điểm trung bình cao hơn 7.5
select c.course_name as "Tên môn học",
       avg(e.score)  as "Điểm trung bình"
from courses c
         join enrollments e on c.course_id = e.course_id
group by c.course_name
having avg(e.score) > 7.5;
--4. JOIN:
--a. Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)
select s.full_name   as "Tên sinh viên",
       c.course_name as "Tên môn học",
       c.credit      as "Số tín chỉ",
       e.score       as "Điểm"
from students s
         join enrollments e on e.student_id = s.student_id
         join courses c on e.course_id = c.course_id
order by full_name;

--5. Subquery:
--a. Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
--b. Gợi ý: dùng AVG(score) trong subquery
select s.full_name  as "Tên sinh viên",
       avg(e.score) as "Điểm trung bình"
from students s
         join enrollments e on s.student_id = e.student_id
         join courses c on c.course_id = e.course_id
group by s.full_name
having avg(e.score) > (select avg(score)
                       from enrollments);
