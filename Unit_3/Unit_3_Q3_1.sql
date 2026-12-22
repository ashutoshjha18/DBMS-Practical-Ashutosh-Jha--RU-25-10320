-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 3
-- Question Number: 3.1
-- Practical Title: Academic Records: DDL, DML & Constraints

CREATE TABLE department (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(60) UNIQUE NOT NULL,
    building VARCHAR(40) NOT NULL
);

CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 16 AND age <= 60),
    dept_id INT NOT NULL REFERENCES department(dept_id)
);

CREATE TABLE faculty (
    faculty_id SERIAL PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(10,2) CHECK (salary > 0),
    dept_id INT NOT NULL REFERENCES department(dept_id)
);

CREATE TABLE course (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(15) UNIQUE NOT NULL,
    title VARCHAR(100) NOT NULL,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id INT NOT NULL REFERENCES department(dept_id),
    faculty_id INT REFERENCES faculty(faculty_id)
);

CREATE TABLE enrollment (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES student(student_id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES course(course_id) ON DELETE CASCADE,
    semester VARCHAR(15) NOT NULL,
    grade CHAR(2) CHECK (grade IN ('A+', 'A', 'B+', 'B', 'C', 'D', 'F')),
    UNIQUE (student_id, course_id, semester)
);

INSERT INTO department (dept_name, building) VALUES
('Computer Science', 'Block A'), ('Electronics', 'Block B'), ('Mechanical', 'Block C');

INSERT INTO faculty (full_name, email, salary, dept_id) VALUES
('Dr. Anil Sharma', 'anil@uni.edu', 95000, 1),
('Dr. Meera Iyer', 'meera@uni.edu', 92000, 1),
('Dr. Rajesh Kulkarni', 'rajesh@uni.edu', 88000, 2),
('Dr. Sunita Rao', 'sunita@uni.edu', 90000, 3);

INSERT INTO student (full_name, email, age, dept_id) VALUES
('Aarav Singh', 'aarav@uni.edu', 20, 1), ('Bhavna Patel', 'bhavna@uni.edu', 21, 1),
('Chirag Joshi', 'chirag@uni.edu', 19, 1), ('Divya Menon', 'divya@uni.edu', 20, 2),
('Eshan Gupta', 'eshan@uni.edu', 22, 2), ('Farah Khan', 'farah@uni.edu', 21, 2),
('Gaurav Das', 'gaurav@uni.edu', 20, 3), ('Heena Verma', 'heena@uni.edu', 19, 3);

INSERT INTO course (course_code, title, credits, dept_id, faculty_id) VALUES
('CS101', 'Database Management', 4, 1, 1), ('CS102', 'Operating Systems', 4, 1, 2),
('EC201', 'Digital Logic', 3, 2, 3), ('EC202', 'Microprocessors', 4, 2, 3),
('ME301', 'Thermodynamics', 4, 3, 4), ('ME302', 'Fluid Mechanics', 3, 3, 4);

INSERT INTO enrollment (student_id, course_id, semester, grade) VALUES
(1,1,'Fall-26','A'), (1,2,'Fall-26','A+'), (2,1,'Fall-26','B+'), (2,2,'Fall-26','A'),
(3,1,'Fall-26','B'), (4,3,'Fall-26','A'), (4,4,'Fall-26','B+'), (5,3,'Fall-26','C'),
(6,4,'Fall-26','A'), (7,5,'Fall-26','B'), (7,6,'Fall-26','B+'), (8,5,'Fall-26','A');

ALTER TABLE student ADD COLUMN phone VARCHAR(15);
ALTER TABLE student ALTER COLUMN age SET NOT NULL;
UPDATE student SET phone = '9876500001' WHERE student_id = 1;
DELETE FROM enrollment WHERE student_id = 5 AND course_id = 3;

-- Invalid Constraint Demo (uncomment to test)
-- INSERT INTO student (full_name, email, age, dept_id) VALUES ('Minor Test', 'minor@uni.edu', 12, 1);