-- Patients
CREATE TABLE patients (
    patient_id VARCHAR PRIMARY KEY,
    first_name VARCHAR,
    last_name VARCHAR,
    gender VARCHAR,
    date_of_birth DATE,
    contact_number VARCHAR,         
    address VARCHAR,
    registration_date DATE,
    insurance_provider VARCHAR,
    insurance_number VARCHAR,
    email VARCHAR
);

-- Doctors
CREATE TABLE doctors (
    doctor_id VARCHAR PRIMARY KEY,
    first_name VARCHAR,
    last_name VARCHAR,
    specialization VARCHAR,
    phone_number VARCHAR,
    years_experience INT,
    hospital_branch VARCHAR,
    email VARCHAR
);

-- Appointments
CREATE TABLE appointments (
    appointment_id VARCHAR PRIMARY KEY,
    patient_id VARCHAR,
    doctor_id VARCHAR,
    appointment_date DATE,
    appointment_time TIME,
    reason_for_visit VARCHAR,
    status VARCHAR,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Treatments
CREATE TABLE treatments (
    treatment_id VARCHAR PRIMARY KEY,
    appointment_id VARCHAR,
    treatment_type VARCHAR,
    description VARCHAR,
    cost FLOAT,
    treatment_date DATE,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- Billing
CREATE TABLE billing (
    bill_id VARCHAR PRIMARY KEY,
    patient_id VARCHAR,
    treatment_id VARCHAR,
    bill_date DATE,
    amount FLOAT,
    payment_method VARCHAR,
    payment_status VARCHAR,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (treatment_id) REFERENCES treatments(treatment_id)
);

