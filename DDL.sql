USE HEALTHCARE
-- -----------------------------------------------------------------------------
-- Doctor
-- -----------------------------------------------------------------------------

CREATE TABLE doctor (
    doctor_id       INT   PRIMARY KEY IDENTITY(1, 1),
    first_name      VARCHAR(100)    NOT NULL,
    last_name       VARCHAR(100)    NOT NULL,
    specialization  VARCHAR(150),
    license_no      VARCHAR(100)    NOT NULL UNIQUE,
    phone           VARCHAR(10)     NOT NULL CHECK(phone like '[1-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' and len(phone)=10),
    email           VARCHAR(255)    NOT NULL CHECK(email like '%@%.%'),
    hire_date       DATE			NOT NULL
);
go



-- -----------------------------------------------------------------------------
-- Patient
-- -----------------------------------------------------------------------------

CREATE TABLE patient (
    patient_id      INT            PRIMARY KEY IDENTITY(101, 1),
    first_name      VARCHAR(100)    NOT NULL,
    last_name       VARCHAR(100)    NOT NULL,
    date_of_birth   DATE            NOT NULL,
    gender          VARCHAR(20),
    blood_group     VARCHAR(10),
    ssn             VARCHAR(20)     UNIQUE,
    phone           VARCHAR(10)     NOT NULL CHECK(phone like '[1-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' and len(phone)=10),
    email           VARCHAR(255)    NOT NULL CHECK(email like '%@%.%'),
    address         VARCHAR(254)
);


-- -----------------------------------------------------------------------------
-- Insurance Provider
-- -----------------------------------------------------------------------------

CREATE TABLE insurance_provider (
    provider_id     INT PRIMARY KEY IDENTITY(1, 1),
    name            VARCHAR(200)    NOT NULL,
    type            VARCHAR(100),
    phone           VARCHAR(30),
    email           VARCHAR(254),
    address         VARCHAR(MAX)
);


-- -----------------------------------------------------------------------------
-- Insurance
-- -----------------------------------------------------------------------------
CREATE TABLE insurance (
    insurance_id    INT PRIMARY KEY IDENTITY(1, 1),
    patient_id      INT            NOT NULL,
    provider_id     INT            NOT NULL,
    policy_no       VARCHAR(100)    NOT NULL,
    policy_name     VARCHAR(200),
    start_date      DATE            NOT NULL,
    end_date        DATE			NOT NULL,
    coverage_limit  DECIMAL(14,2),
    copay_amount    DECIMAL(12,2),
    FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
	FOREIGN KEY (provider_id) REFERENCES insurance_provider (provider_id) 
);
GO

-- -----------------------------------------------------------------------------
-- Appointment
-- -----------------------------------------------------------------------------
CREATE TABLE appointment (
    appt_id         INT            PRIMARY KEY IDENTITY(1, 1),
    patient_id      INT            NOT NULL,
    doctor_id       INT            NOT NULL,
    appt_date       DATE            NOT NULL,
    start_time      TIME            NOT NULL,
    end_time        TIME,
	FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
	FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

-- -----------------------------------------------------------------------------
-- Diagnosis
-- -----------------------------------------------------------------------------
CREATE TABLE diagnosis (
    diagnosis_id    INT            PRIMARY KEY IDENTITY(1, 1),
    doctor_id       INT            NOT NULL,
    patient_id      INT            NOT NULL,
    appt_id         INT            NOT NULL,
    description     VARCHAR(MAX)   NOT NULL,
    diagnosis_date  DATE           NOT NULL,
    severity        VARCHAR(50),
 
    FOREIGN KEY (doctor_id) REFERENCES doctor (doctor_id),
	FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
	FOREIGN KEY (appt_id) REFERENCES appointment (appt_id)
);
 
 
-- -----------------------------------------------------------------------------
-- Lab Test
-- -----------------------------------------------------------------------------
CREATE TABLE lab_test (
    test_id         INT            PRIMARY KEY IDENTITY(1, 1),
    doctor_id       INT            NOT NULL,
    patient_id      INT            NOT NULL,
    appt_id         INT            NOT NULL,
    test_name       VARCHAR(200)    NOT NULL,
    test_result     VARCHAR(500),
    description     VARCHAR(MAX),
    ordered_at      DATETIME     NOT NULL,
    completed_at    DATETIME,
    notes           VARCHAR(MAX),
 
    FOREIGN KEY (doctor_id) REFERENCES doctor (doctor_id),
	FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
	FOREIGN KEY (appt_id) REFERENCES appointment (appt_id)
);
 
 
-- -----------------------------------------------------------------------------
-- Medication
-- -----------------------------------------------------------------------------
CREATE TABLE medication (
    medication_id   INT            PRIMARY KEY IDENTITY(1, 1),
    name            VARCHAR(200)    NOT NULL,
    strength        VARCHAR(100),
    form_intake     VARCHAR(100),
    manufacturer    VARCHAR(200)
);
 
 
-- -----------------------------------------------------------------------------
-- Prescription
-- -----------------------------------------------------------------------------
CREATE TABLE prescription (
    prescription_id     INT            PRIMARY KEY IDENTITY(1, 1),
    diagnosis_id        INT            NOT NULL,
    patient_id          INT            NOT NULL,
    medication_id       INT            NOT NULL,
    doctor_id           INT            NOT NULL,
    dosage              VARCHAR(100)   NOT NULL,
    frequency_per_day   INT	         NOT NULL,
    instructions        VARCHAR(MAX),
    start_date          DATE            NOT NULL,
    end_date            DATE			NOT NULL,
 
    FOREIGN KEY (diagnosis_id) REFERENCES diagnosis (diagnosis_id),
    FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
	FOREIGN KEY (medication_id) REFERENCES medication (medication_id),
	FOREIGN KEY (doctor_id) REFERENCES doctor (doctor_id)
);
 
 
-- -----------------------------------------------------------------------------
-- Billing
-- -----------------------------------------------------------------------------
CREATE TABLE billing (
    billing_id          INT            PRIMARY KEY IDENTITY(1, 1),
    patient_id          INT            NOT NULL,
    appt_id             INT            NOT NULL UNIQUE,
    insurance_id        INT,
    total_amount        NUMERIC(14,2)   NOT NULL,
    insurance_covered   NUMERIC(14,2)   NOT NULL,
    patient_due         NUMERIC(14,2)   NOT NULL,
    status              VARCHAR(50)     NOT NULL,
    due_date            DATE,
    payment_date        DATE,
    FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
    FOREIGN KEY (appt_id) REFERENCES appointment (appt_id),
    FOREIGN KEY (insurance_id) REFERENCES insurance (insurance_id)
);


-- -----------------------------------------------------------------------------
-- Other DDL Commands - DROP, ALTER, Truncate
-- -----------------------------------------------------------------------------
CREATE TABLE TEST_DDL (
	id VARCHAR(20) PRIMARY KEY,
	name VARCHAR(100),
	salary float
);
GO

-- ALTER TABLE - ADD, DROP, ALTER

-- Scenario: I want to change the datatype of my primary key.
-- Check the existing constraint on id column:
sp_helpindex TEST_DDL

--Drop the existing primary key constraint
ALTER TABLE TEST_DDL
DROP CONSTRAINT PK__TEST_DDL__3213E83F33A80506

-- change the datatype and make sure your column is not null.
ALTER TABLE TEST_DDL
ALTER COLUMN id INT NOT NULL

-- Add the primary key constraint back to the column
ALTER TABLE TEST_DDL
ADD CONSTRAINT PK__TEST_DDL__3213E83F33A80506 PRIMARY KEY(id)

-- Drop the table TEST_DDL
DROP TABLE TEST_DDL