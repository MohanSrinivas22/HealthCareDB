-- -----------------------------------------------------------------------------
-- DML Operations on HealthCare DB.
-- -----------------------------------------------------------------------------


-- -----------------------------------------------------------------------------
-- Insertion of records.
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- Doctor (2 records)
-- -----------------------------------------------------------------------------
INSERT INTO doctor (first_name, last_name, specialization, license_no, phone, email, hire_date)
VALUES
('James',   'Wilson',  'Cardiology',       'LIC-001', '9876543210', 'james.wilson@hospital.com',  '2018-03-15'),
('Sarah',   'Connor',  'General Practice', 'LIC-002', '9123456780', 'sarah.connor@hospital.com',  '2020-07-01');


-- -----------------------------------------------------------------------------
-- Patient (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO patient (first_name, last_name, date_of_birth, gender, blood_group, ssn, phone, email, address)
VALUES
('John',  'Smith',   '1990-04-12', 'Male',   'O+',  'SSN-101', '8001234567', 'john.smith@gmail.com',   '12 Elm Street, Boston, MA'),
('Emily', 'Johnson', '1985-09-23', 'Female', 'A+',  'SSN-102', '8007654321', 'emily.j@gmail.com',      '45 Oak Avenue, Austin, TX'),
('Carlos','Rivera',  '1978-01-30', 'Male',   'B-',  'SSN-103', '8009876543', 'carlos.r@gmail.com',     '89 Pine Road, Miami, FL');


-- -----------------------------------------------------------------------------
-- Insurance Provider (2 records)
-- -----------------------------------------------------------------------------
INSERT INTO insurance_provider (name, type, phone, email, address)
VALUES
('BlueCross BlueShield', 'PPO', '8002625200', 'contact@bcbs.com',       '225 N Michigan Ave, Chicago, IL'),
('Aetna Health',         'HMO', '8002387742', 'support@aetna.com',      '151 Farmington Ave, Hartford, CT');


-- -----------------------------------------------------------------------------
-- Insurance (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO insurance (patient_id, provider_id, policy_no, policy_name, start_date, end_date, coverage_limit, copay_amount)
VALUES
(101, 1, 'POL-10001', 'BlueCross PPO Plan',  '2023-01-01', '2025-12-31', 100000.00, 20.00),
(102, 2, 'POL-10002', 'Aetna HMO Basic',     '2023-06-01', '2025-05-31',  80000.00, 15.00),
(103, 1, 'POL-10003', 'BlueCross PPO Plus',  '2024-01-01', '2025-12-31', 120000.00, 25.00);


-- -----------------------------------------------------------------------------
-- Appointment (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO appointment (patient_id, doctor_id, appt_date, start_time, end_time)
VALUES
(101, 1, '2024-11-01', '09:00', '09:30'),
(102, 2, '2024-11-03', '10:00', '10:30'),
(103, 1, '2024-11-05', '14:00', '14:45');


-- -----------------------------------------------------------------------------
-- Diagnosis (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO diagnosis (doctor_id, patient_id, appt_id, description, diagnosis_date, severity)
VALUES
(1, 101, 1, 'Hypertension Stage 1',        '2024-11-01', 'moderate'),
(2, 102, 2, 'Upper respiratory infection', '2024-11-03', 'mild'),
(1, 103, 3, 'Type 2 Diabetes',             '2024-11-05', 'severe');


-- -----------------------------------------------------------------------------
-- Lab Test (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO lab_test (doctor_id, patient_id, appt_id, test_name, test_result, description, ordered_at, completed_at, notes)
VALUES
(1, 101, 1, 'Blood Pressure Panel', 'Elevated - 145/95', 'Routine BP screening',         '2024-11-01 09:15:00', '2024-11-01 10:00:00', 'Follow up in 2 weeks'),
(2, 102, 2, 'Throat Culture',       'Bacterial positive', 'Check for strep throat',      '2024-11-03 10:10:00', '2024-11-03 11:30:00', 'Antibiotics prescribed'),
(1, 103, 3, 'HbA1c Test',           '8.2%',               'Diabetes glucose monitoring', '2024-11-05 14:10:00', '2024-11-05 15:00:00', 'Diet changes recommended');


-- -----------------------------------------------------------------------------
-- Medication (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO medication (name, strength, form_intake, manufacturer)
VALUES
('Lisinopril',  '10mg',  'Tablet', 'Zestril Pharma'),
('Amoxicillin', '500mg', 'Capsule','Pfizer'),
('Metformin',   '500mg', 'Tablet', 'Bristol-Myers Squibb');


-- -----------------------------------------------------------------------------
-- Prescription (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO prescription (diagnosis_id, patient_id, medication_id, doctor_id, dosage, frequency_per_day, instructions, start_date, end_date)
VALUES
(1, 101, 1, 1, '10mg',  1, 'Take once daily in the morning with water', '2024-11-01', '2025-11-01'),
(2, 102, 2, 2, '500mg', 3, 'Take every 8 hours with food',              '2024-11-03', '2024-11-10'),
(3, 103, 3, 1, '500mg', 2, 'Take twice daily with meals',               '2024-11-05', '2025-11-05');


-- -----------------------------------------------------------------------------
-- Billing (3 records)
-- -----------------------------------------------------------------------------
INSERT INTO billing (patient_id, appt_id, insurance_id, total_amount, insurance_covered, patient_due, status, due_date, payment_date)
VALUES
(101, 1, 1, 250.00, 200.00,  50.00, 'paid',    '2024-11-15', '2024-11-10'),
(102, 2, 2, 180.00, 150.00,  30.00, 'paid',    '2024-11-17', '2024-11-14'),
(103, 3, 3, 320.00, 250.00,  70.00, 'pending', '2024-11-20', NULL);