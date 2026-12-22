-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 2
-- Question Number: 2.3
-- Practical Title: Relational Algebra Query Workbench

CREATE TABLE department (
    dept_id VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE student (
    student_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    dept_id VARCHAR(10) REFERENCES department(dept_id)
);

CREATE TABLE course (
    course_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    dept_id VARCHAR(10) REFERENCES department(dept_id)
);

CREATE TABLE enrollment (
    student_id VARCHAR(10) REFERENCES student(student_id),
    course_id VARCHAR(10) REFERENCES course(course_id),
    grade CHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO department VALUES ('D1', 'CSE'), ('D2', 'ECE');
INSERT INTO student VALUES ('S1', 'Amit', 'D1'), ('S2', 'Bhavna', 'D1'), ('S3', 'Chirag', 'D2');
INSERT INTO course VALUES ('C101', 'DBMS', 'D1'), ('C102', 'OS', 'D1'), ('C201', 'VLSI', 'D2');
INSERT INTO enrollment VALUES ('S1', 'C101', 'A'), ('S1', 'C102', 'B+'), ('S2', 'C101', 'A');

SELECT s.student_id, s.name
FROM student s
JOIN department d ON s.dept_id = d.dept_id
WHERE d.dept_name = 'CSE';

SELECT s.student_id, s.name
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
WHERE e.course_id = 'C101';

SELECT c.course_id, c.title
FROM course c
WHERE c.course_id NOT IN (SELECT course_id FROM enrollment);

SELECT s.student_id, s.name
FROM student s
WHERE NOT EXISTS (
    SELECT c.course_id FROM course c WHERE c.dept_id = 'D1'
    EXCEPT
    SELECT e.course_id FROM enrollment e WHERE e.student_id = s.student_id
);

SELECT student_id FROM enrollment WHERE course_id = 'C101'
UNION
SELECT student_id FROM enrollment WHERE course_id = 'C102';