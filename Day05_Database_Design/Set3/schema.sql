DROP DATABASE IF EXISTS hospital_db; CREATE DATABASE hospital_db; USE hospital_db;
CREATE TABLE department(dept_id INT PRIMARY KEY, dept_name VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE doctor(doctor_id INT PRIMARY KEY, doctor_name VARCHAR(40) NOT NULL, dept_id INT NOT NULL, FOREIGN KEY(dept_id) REFERENCES department(dept_id));
CREATE TABLE patient(patient_id INT PRIMARY KEY, patient_name VARCHAR(40) NOT NULL, address VARCHAR(60) NOT NULL);
CREATE TABLE visit(visit_id INT PRIMARY KEY, patient_id INT NOT NULL, doctor_id INT NOT NULL, visit_date DATE NOT NULL CHECK(visit_date>='2000-01-01'), diagnosis VARCHAR(60), prescription VARCHAR(100), status VARCHAR(10) NOT NULL DEFAULT 'OPEN',
 FOREIGN KEY(patient_id) REFERENCES patient(patient_id), FOREIGN KEY(doctor_id) REFERENCES doctor(doctor_id));
CREATE TABLE billing(bill_id INT PRIMARY KEY, visit_id INT NOT NULL UNIQUE, amount DECIMAL(10,2) NOT NULL CHECK(amount>=0), FOREIGN KEY(visit_id) REFERENCES visit(visit_id));
