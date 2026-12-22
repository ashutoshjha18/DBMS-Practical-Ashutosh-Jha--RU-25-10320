-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 5
-- Question Number: 5.1
-- Practical Title: PL/pgSQL Stored Procedure & Function Toolkit

CREATE TABLE employee (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    department VARCHAR(50) NOT NULL,
    basic_pay NUMERIC(10,2) NOT NULL CHECK (basic_pay > 0),
    allowances NUMERIC(10,2) DEFAULT 0,
    deductions NUMERIC(10,2) DEFAULT 0
);

CREATE TABLE salary_transaction (
    txn_id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL REFERENCES employee(emp_id),
    pay_month VARCHAR(20) NOT NULL,
    net_salary NUMERIC(10,2) NOT NULL,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employee (full_name, department, basic_pay, allowances, deductions) VALUES
('Rohan Sharma', 'IT', 50000, 10000, 5000),
('Anita Desai', 'IT', 60000, 12000, 7000),
('Vikram Nair', 'HR', 42000, 6000, 3000);

CREATE OR REPLACE FUNCTION calc_net_salary(
    p_basic NUMERIC,
    p_allowances NUMERIC,
    p_deductions NUMERIC
) RETURNS NUMERIC AS $$
BEGIN
    IF p_basic < 0 OR p_allowances < 0 OR p_deductions < 0 THEN
        RAISE EXCEPTION 'Salary components cannot be negative';
    END IF;
    RETURN (p_basic + p_allowances - p_deductions);
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE PROCEDURE process_dept_payroll(
    p_dept VARCHAR,
    p_month VARCHAR
) AS $$
DECLARE
    emp_cur CURSOR FOR
        SELECT emp_id, basic_pay, allowances, deductions
        FROM employee
        WHERE department = p_dept;
    v_emp RECORD;
    v_net NUMERIC;
    v_count INT := 0;
BEGIN
    OPEN emp_cur;
    LOOP
        FETCH emp_cur INTO v_emp;
        EXIT WHEN NOT FOUND;

        v_net := calc_net_salary(v_emp.basic_pay, v_emp.allowances, v_emp.deductions);

        INSERT INTO salary_transaction (emp_id, pay_month, net_salary)
        VALUES (v_emp.emp_id, p_month, v_net);

        v_count := v_count + 1;
    END LOOP;
    CLOSE emp_cur;

    IF v_count = 0 THEN
        RAISE NOTICE 'No employees found in department: %', p_dept;
    ELSE
        RAISE NOTICE 'Processed payroll for % employee(s) in %.', v_count, p_dept;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Payroll processing failed: %', SQLERRM;
END;
$$ LANGUAGE plpgsql;

CALL process_dept_payroll('IT', 'December-2026');
SELECT * FROM salary_transaction;