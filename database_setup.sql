-- Hospital Management System Database Setup
-- Run this script in your MySQL database to create the required tables

-- Create database (uncomment if you want to create a new database)
-- CREATE DATABASE IF NOT EXISTS hospital_management;
-- USE hospital_management;

-- DOCTOR DETAILS
CREATE TABLE doctor_details (
    id INT(10) PRIMARY KEY,
    name VARCHAR(32),
    email VARCHAR(32),
    password VARCHAR(32),
    mobile VARCHAR(10),
    address VARCHAR(32),
    qualification VARCHAR(32),
    gender VARCHAR(10),
    bloodgroup VARCHAR(32),
    dateofjoining VARCHAR(15)
);

-- PATIENT
CREATE TABLE patient (
    ID INT NOT NULL,
    Name VARCHAR(30),
    Age INT,
    Gender VARCHAR(6),
    Address VARCHAR(50),
    District VARCHAR(25),
    Ph_no VARCHAR(10),
    Bloodgrp VARCHAR(5),
    Appointment DATE,
    Symptoms VARCHAR(100),
    Doctor VARCHAR(30),
    PRIMARY KEY (ID)
);

-- DIAGNOSIS
CREATE TABLE diagnosis (
    MedID INT NOT NULL,
    Patientname VARCHAR(100),
    Diagnosis VARCHAR(100),
    Medicine VARCHAR(100),
    Quantity VARCHAR(100),
    Ward VARCHAR(4),
    ID INT NOT NULL,
    FOREIGN KEY (ID) REFERENCES patient(ID),
    PRIMARY KEY (MedID)
);

-- ROOM
CREATE TABLE room (
    RoomID INT NOT NULL,
    roomtype VARCHAR(32),
    patientname VARCHAR(32),
    ad_date VARCHAR(32),
    ID INT NOT NULL,
    MedID INT NOT NULL,
    FOREIGN KEY (MedID) REFERENCES diagnosis(MedID),
    FOREIGN KEY (ID) REFERENCES patient(ID)
);

-- MEDICINE
CREATE TABLE medicine (
    medname VARCHAR(50) NOT NULL,
    rupees INT NOT NULL,
    PRIMARY KEY (medname)
);

-- Insert sample medicine data
INSERT INTO medicine (medname, rupees) VALUES
('Dolo', 5),
('Paracetamol', 3),
('Eldopher', 2),
('Amlong', 6),
('Erythromycin', 10),
('Evion', 3),
('Aciloc', 1),
('Wysolene', 4),
('Pantocid', 9),
('Carnisure', 15),
('Snepdol', 7),
('Dulotin', 9),
('Prothiaden', 7),
('Gabarich', 11),
('Deriphyllin', 19),
('Vent', 1);

-- PHARMACY
CREATE TABLE pharmacy (
    billid INT NOT NULL PRIMARY KEY,
    id INT NOT NULL,
    bill INT,
    FOREIGN KEY (id) REFERENCES patient(ID)
);

-- ADMIN
CREATE TABLE admin (
    id VARCHAR(10),
    name VARCHAR(15),
    email VARCHAR(25),
    password VARCHAR(15),
    PRIMARY KEY (id)
);

-- Insert default admin accounts (change passwords in production!)
INSERT INTO admin (id, name, email, password) VALUES
('GHSH123', 'Veera', 'veera4721', 'abc123'),
('GHSH324', 'Sara', 'saramhd@gmail.com', 'ABcd@1111');

-- Create indexes for better performance
CREATE INDEX idx_patient_doctor ON patient(Doctor);
CREATE INDEX idx_diagnosis_patient ON diagnosis(ID);
CREATE INDEX idx_room_patient ON room(ID); 