DROP DATABASE IF EXISTS EDU_PRO;
CREATE DATABASE EDU_PRO;
USE EDU_PRO;

CREATE TABLE teachers (
id VARCHAR(15) PRIMARY KEY, 
full_name VARCHAR(80) NOT NULL,  
salary DECIMAL(10,2) CHECK(salary >= 0)
);

CREATE TABLE courses (
course_id VARCHAR(15) PRIMARY KEY,  
course_name VARCHAR(70) NOT NULL,
teacher_id VARCHAR(15) ,
FOREIGN KEY (teacher_id) REFERENCES teachers(id),
credits TEXT ,
tuition_fee DECIMAL(10,4) CHECK(tuition_fee >= 0) 
);

CREATE TABLE students (
student_id VARCHAR(15) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
date_of_birth DATE NOT NULL,
gender ENUM ('F','M') NOT NULL
);

CREATE TABLE enrollments (
enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id VARCHAR(15) NOT NULL,
FOREIGN KEY (student_id) REFERENCES students(student_id),
course_id VARCHAR(15) NOT NULL,
FOREIGN KEY (course_id) REFERENCES courses(course_id),
enrollment_date DATE DEFAULT(CURDATE()),
score DECIMAL(10,2)
);

INSERT INTO teachers (id, full_name, salary) VALUES
('T01', 'Nguyen Van A', 1500.00),
('T02', 'Tran Thi B', 1800.50),
('T03', 'Le Van C', 2000.75);

INSERT INTO courses (course_id, course_name, teacher_id, credits, tuition_fee) VALUES
('C01', 'IT', 'T01', '3', 1200.0000),
('C02', 'Data Structures', 'T02', '4', 1500.0000),
('C03', 'Web Development', 'T03', '3', 1300.0000),
('C04', 'IT', 'T01', '4', 2000.0000),
('C05', 'Computer Networks', 'T02', '3', 1400.0000),
('C06', 'Artificial Intelligence', NULL, '4', 2200.0000);

INSERT INTO students (student_id, full_name, date_of_birth, gender) VALUES
('S01', 'Pham Van A', '2005-03-12', 'M'),
('S02', 'Nguyen Thi B', '2006-07-25', 'F'),
('S03', 'Tran Van C', '2007-01-15', 'M'),
('S04', 'Le Thi D', '2005-11-30', 'F'),
('S05', 'Hoang Van E', '2006-05-09', 'M'),
('S06', 'Pham Thi F', '2007-09-18', 'F'),
('S07', 'Do Van G', '2005-06-21', 'M'),
('S08', 'Bui Thi H', '2006-02-14', 'F'),
('S09', 'Dang Van I', '2007-12-01', 'M'),
('S10', 'Vu Thi K', '2005-08-08', 'F');

INSERT INTO enrollments (student_id, course_id, enrollment_date, score) VALUES
('S01', 'C01', '2026-01-10', 8.5),
('S02', 'C02', CURDATE(), 7.0),
('S03', 'C03', '2026-02-05', 9.0),
('S04', 'C01', '2026-01-25', 6.5),
('S05', 'C02', CURDATE(), 8.0),
('S06', 'C04', '2026-03-12', 7.5),
('S07', 'C05', '2026-02-28', 8.8),
('S08', 'C03', '2026-03-20', 9.2),
('S09', 'C04', '2026-04-01', 6.8),
('S10', 'C05', CURDATE(), 7.9),
('S01', 'C06', '2026-01-18', 8.3),
('S02', 'C01', '2026-02-22', 7.6),
('S03', 'C02', '2026-03-30', NULL),
('S04', 'C03', '2026-04-10', NULL),
('S05', 'C04', '2026-02-14', 8.9);

-- Các giảng viên môn 'IT' vừa được duyệt tăng lương cơ bản thêm 10%. Hãy viết lệnh để tăng lương trong hệ thống. 
UPDATE teachers
SET salary = salary * 1.1
WHERE id IN (
    SELECT teacher_id
    FROM courses
    WHERE course_name = 'IT'
);