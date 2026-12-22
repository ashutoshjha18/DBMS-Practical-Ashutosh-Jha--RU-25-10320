-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 2
-- Question Number: 2.2
-- Practical Title: Relational Model, Keys & Integrity Constraints

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    roll_no VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE subject (
    subject_id INT PRIMARY KEY,
    subject_code VARCHAR(15) UNIQUE NOT NULL,
    subject_name VARCHAR(100) NOT NULL
);

CREATE TABLE exam (
    exam_id INT PRIMARY KEY,
    subject_id INT NOT NULL REFERENCES subject(subject_id),
    exam_date DATE NOT NULL,
    total_marks INT NOT NULL CHECK (total_marks > 0)
);

CREATE TABLE question (
    question_id INT PRIMARY KEY,
    exam_id INT NOT NULL REFERENCES exam(exam_id),
    question_text TEXT NOT NULL,
    marks INT NOT NULL CHECK (marks > 0)
);

CREATE TABLE student_response (
    response_id INT PRIMARY KEY,
    student_id INT NOT NULL REFERENCES student(student_id),
    question_id INT NOT NULL REFERENCES question(question_id),
    selected_option CHAR(1) CHECK (selected_option IN ('A', 'B', 'C', 'D')),
    UNIQUE (student_id, question_id)
);

INSERT INTO student VALUES (1, 'CS2026-01', 'rohan@uni.edu', 'Rohan Verma');
INSERT INTO subject VALUES (10, 'CS301', 'DBMS');
INSERT INTO exam VALUES (100, 10, '2026-12-20', 50);
INSERT INTO question VALUES (1001, 100, 'What does ACID stand for?', 5);
INSERT INTO student_response VALUES (1, 1, 1001, 'A');

-- Invalid Case 1: Referential Integrity Violation (non-existent student_id = 999)
-- INSERT INTO student_response VALUES (2, 999, 1001, 'B');

-- Invalid Case 2: Domain Integrity Violation (invalid option 'Z')
-- INSERT INTO student_response VALUES (3, 1, 1001, 'Z');

-- Invalid Case 3: Entity Integrity Violation (NULL primary key)
-- INSERT INTO student VALUES (NULL, 'CS2026-02', 'neha@uni.edu', 'Neha Kapoor');