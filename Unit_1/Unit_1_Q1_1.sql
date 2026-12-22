-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 1
-- Question Number: 1.1
-- Practical Title: University Database Blueprint

CREATE TABLE department (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(80) UNIQUE NOT NULL,
    building VARCHAR(40) NOT NULL,
    hod_name VARCHAR(80)
);

CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dob DATE NOT NULL,
    dept_id INT NOT NULL REFERENCES department(dept_id)
);

CREATE TABLE course (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(15) UNIQUE NOT NULL,
    course_title VARCHAR(100) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    dept_id INT NOT NULL REFERENCES department(dept_id)
);

CREATE TABLE enrollment (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES student(student_id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES course(course_id) ON DELETE CASCADE,
    semester VARCHAR(20) NOT NULL,
    grade CHAR(2)
);

INSERT INTO department (dept_name, building, hod_name) VALUES
('Computer Science', 'Block A', 'Dr. A. Sharma'),
('Electronics', 'Block B', 'Dr. R. Kulkarni');

INSERT INTO student (full_name, email, dob, dept_id) VALUES
('Aarav Singh', 'aarav@uni.edu', '2005-03-14', 1),
('Priya Nair', 'priya@uni.edu', '2004-09-22', 2);

INSERT INTO course (course_code, course_title, credits, dept_id) VALUES
('CS101', 'DBMS', 4, 1),
('EC201', 'Digital Circuits', 3, 2);

INSERT INTO enrollment (student_id, course_id, semester, grade) VALUES
(1, 1, 'Fall-2026', 'A'),
(2, 2, 'Fall-2026', 'A+');

CREATE VIEW exam_cell_view AS
SELECT s.student_id, s.full_name, c.course_code, e.semester, e.grade
FROM enrollment e
JOIN student s ON e.student_id = s.student_id
JOIN course c ON e.course_id = c.course_id;

ALTER TABLE student ADD COLUMN phone_number VARCHAR(15);

CREATE INDEX idx_student_email ON student(email);

SELECT * FROM exam_cell_view;