-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 1
-- Question Number: 1.2
-- Practical Title: Relational Database Design for a Clinic

CREATE TABLE patient (
    patient_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE doctor (
    doctor_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(80) NOT NULL
);

CREATE TABLE appointment (
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patient(patient_id),
    doctor_id INT NOT NULL REFERENCES doctor(doctor_id),
    appt_datetime TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled' CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE prescription (
    prescription_id SERIAL PRIMARY KEY,
    appointment_id INT NOT NULL REFERENCES appointment(appointment_id),
    medication VARCHAR(150) NOT NULL,
    dosage VARCHAR(100) NOT NULL
);

CREATE TABLE billing (
    bill_id SERIAL PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL REFERENCES appointment(appointment_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_status VARCHAR(20) DEFAULT 'Pending' CHECK (payment_status IN ('Pending', 'Paid'))
);

INSERT INTO patient (full_name, dob, phone) VALUES
('Aarav Mehta', '1995-04-12', '9876543210'),
('Neha Kapoor', '1988-11-23', '9811223344');

INSERT INTO doctor (full_name, specialization) VALUES
('Dr. Sunita Rao', 'Cardiology'),
('Dr. Vikram Joshi', 'General Medicine');

INSERT INTO appointment (patient_id, doctor_id, appt_datetime, status) VALUES
(1, 2, '2026-12-23 10:30:00', 'Completed'),
(2, 1, '2026-12-24 14:00:00', 'Scheduled');

INSERT INTO prescription (appointment_id, medication, dosage) VALUES
(1, 'Paracetamol 500mg', '1 tablet twice daily for 3 days');

INSERT INTO billing (appointment_id, amount, payment_status) VALUES
(1, 600.00, 'Paid'),
(2, 1200.00, 'Pending');

SELECT p.full_name AS patient, d.full_name AS doctor, a.appt_datetime, b.amount, b.payment_status
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id;