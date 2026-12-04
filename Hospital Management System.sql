CREATE DATABASE Hospital_management;
USE Hospital_management;

CREATE TABLE Patients (
patient_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
dob DATE,
gender VARCHAR(10),
phone_number VARCHAR(15),
email VARCHAR(100),
address VARCHAR(200),
registration_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Doctors (
doctor_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
specialization VARCHAR(100),
phone_number VARCHAR(15),
email VARCHAR(100),
available_days VARCHAR(100),
consultation_fee DECIMAL(10,2),
experience_years INT
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
	FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(200),
    prescription VARCHAR(200),
    treatment_date DATE,
    admission_date DATE,
    discharge_date DATE,
    treatment_cost DECIMAL(10,2),
	FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
	FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)
);

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Patients
(name, dob, gender, phone_number, email, address)
VALUES
('Rahul Sharma', '2000-05-12', 'Male', '9876543210', 'rahul@gmail.com', 'Rajkot'),
('Priya Patel', '2002-08-20', 'Female', '9876543211', 'priya@gmail.com', 'Ahmedabad'),
('Amit Shah', '1998-03-15', 'Male', '9876543212', 'amit@gmail.com', 'Surat'),
('Neha Joshi', '2001-11-25', 'Female', '9876543213', 'neha@gmail.com', 'Rajkot'),
('Karan Mehta', '1999-07-10', 'Male', '9876543214', 'karan@gmail.com', 'Vadodara');

INSERT INTO Doctors
(name, specialization, phone_number, email, available_days, consultation_fee, experience_years)
VALUES
('Dr. Raj Patel', 'Cardiology', '9876500001', 'raj@gmail.com', 'Monday-Friday', 1500, 18),
('Dr. Neha Shah', 'Neurology', '9876500002', 'neha@gmail.com', 'Monday-Saturday', 1200, 10),
('Dr. Amit Joshi', 'Dermatology', '9876500003', 'amit@gmail.com', 'Tuesday-Saturday', 800, 4),
('Dr. Priya Mehta', 'Cardiology', '9876500004', 'priya@gmail.com', 'Monday-Friday', 1800, 20),
('Dr. Kunal Shah', 'Orthopedics', '9876500005', 'kunal@gmail.com', 'Wednesday-Sunday', 1000, 7);

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES
(1, 1, CURDATE(), 'Completed'),
(2, 2, DATE_ADD(CURDATE(), INTERVAL 1 DAY), 'Scheduled'),
(3, 3, DATE_SUB(CURDATE(), INTERVAL 2 DAY), 'Completed'),
(4, 4, CURDATE(), 'Scheduled'),
(5, 5, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 'Cancelled'),
(1, 2, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'Completed'),
(2, 3, DATE_SUB(CURDATE(), INTERVAL 15 DAY), 'Completed'),
(3, 1, DATE_ADD(CURDATE(), INTERVAL 3 DAY), 'Scheduled');

INSERT INTO Medical_Records (patient_id, doctor_id, diagnosis, prescription, treatment_date, admission_date, discharge_date, treatment_cost)
VALUES
(1, 1, 'Heart Problem', 'Medicine A', CURDATE(), DATE_SUB(CURDATE(), INTERVAL 5 DAY), CURDATE(), 5000),
(2, 2, 'Migraine', 'Medicine B', CURDATE(), DATE_SUB(CURDATE(), INTERVAL 2 DAY), CURDATE(), 3000),
(3, 3, 'Skin Allergy', 'Medicine C', CURDATE(), CURDATE(), CURDATE(), 1500),
(4, 4, 'Heart Checkup', 'Medicine D', CURDATE(), DATE_SUB(CURDATE(), INTERVAL 3 DAY), CURDATE(), 4000),
(5, 5, 'Bone Pain', 'Medicine E', CURDATE(), DATE_SUB(CURDATE(), INTERVAL 4 DAY), CURDATE(), 2500),
(1, 2, 'Headache', 'Medicine F', CURDATE(), CURDATE(), CURDATE(), 1000);

INSERT INTO Billing (patient_id, appointment_id, amount, payment_status, payment_date)
VALUES
(1, 1, 1500, 'Paid', CURDATE()),
(2, 2, 1200, 'Pending', NULL),
(3, 3, 800, 'Paid', CURDATE()),
(4, 4, 1800, 'Paid', CURDATE()),
(5, 5, 1000, 'Cancelled', NULL),
(1, 6, 1200, 'Paid', CURDATE()),
(2, 7, 800, 'Pending', NULL);

INSERT INTO Departments (department_name)
VALUES
('Heart Department'),
('Brain Department'),
('Skin Department'),
('Bone Department');

INSERT INTO Doctor_Department (doctor_id, department_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 1),
(5, 4);

SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Appointments;
SELECT * FROM Medical_Records;
SELECT * FROM Billing;
SELECT * FROM Departments;
SELECT * FROM Doctor_Department;

UPDATE Patients
SET address = 'Ahmedabad'
WHERE patient_id = 1;

DELETE FROM Appointments
WHERE status = 'Cancelled'
AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

SELECT *
FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SELECT
    patient_id,
    SUM(amount) AS Total_Amount
FROM Billing
WHERE payment_status = 'Paid'
GROUP BY patient_id
ORDER BY Total_Amount DESC
LIMIT 5;

SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

SELECT *
FROM Appointments
WHERE status = 'Scheduled'
AND doctor_id = 3;

SELECT *
FROM Doctors
WHERE specialization = 'Cardiology'
OR specialization = 'Neurology';

SELECT *
FROM Patients
WHERE patient_id NOT IN
(
    SELECT patient_id
    FROM Appointments
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

SELECT *
FROM Doctors
ORDER BY specialization ASC;

SELECT
    doctor_id,
    COUNT(patient_id) AS Total_Patients
FROM Appointments
GROUP BY doctor_id;

SELECT
    D.department_name,
    SUM(B.amount) AS Total_Revenue
FROM Departments D
JOIN Doctor_Department DD
ON D.department_id = DD.department_id
JOIN Doctors DR
ON DD.doctor_id = DR.doctor_id
JOIN Appointments A
ON DR.doctor_id = A.doctor_id
JOIN Billing B
ON A.appointment_id = B.appointment_id
WHERE B.payment_status = 'Paid'
GROUP BY D.department_name;

SELECT SUM(amount) AS Total_Revenue
FROM Billing
WHERE payment_status = 'Paid';

SELECT
    doctor_id,
    COUNT(*) AS Total_Visits
FROM Appointments
GROUP BY doctor_id
ORDER BY Total_Visits DESC
LIMIT 1;

SELECT AVG(consultation_fee) AS Average_Fee
FROM Doctors;

SELECT
    MR.record_id,
    P.name AS Patient_Name,
    D.name AS Doctor_Name,
    MR.diagnosis
FROM Medical_Records MR
JOIN Patients P
ON MR.patient_id = P.patient_id
JOIN Doctors D
ON MR.doctor_id = D.doctor_id;

SELECT
    B.invoice_id,
    B.amount,
    A.appointment_id,
    A.appointment_date
FROM Billing B
JOIN Appointments A
ON B.appointment_id = A.appointment_id;

SELECT
    D.name,
    DP.department_name
FROM Doctors D
INNER JOIN Doctor_Department DD
ON D.doctor_id = DD.doctor_id
INNER JOIN Departments DP
ON DD.department_id = DP.department_id;

SELECT
    P.name,
    A.appointment_id,
    A.status
FROM Patients P
LEFT JOIN Appointments A
ON P.patient_id = A.patient_id
AND A.status = 'Completed';

SELECT
    A.appointment_id,
    A.patient_id,
    B.invoice_id
FROM Billing B
RIGHT JOIN Appointments A
ON B.appointment_id = A.appointment_id
WHERE B.invoice_id IS NULL;

SELECT
    P.patient_id,
    P.name,
    A.appointment_id
FROM Patients P
LEFT JOIN Appointments A
ON P.patient_id = A.patient_id

UNION

SELECT
    P.patient_id,
    P.name,
    A.appointment_id
FROM Patients P
RIGHT JOIN Appointments A
ON P.patient_id = A.patient_id;

SELECT *
FROM Doctors
WHERE doctor_id IN
(
    SELECT doctor_id
    FROM Medical_Records
    GROUP BY doctor_id
    HAVING COUNT(DISTINCT patient_id) > 50
);

SELECT
    patient_id,
    SUM(treatment_cost) AS Total_Spent
FROM Medical_Records
GROUP BY patient_id
ORDER BY Total_Spent DESC
LIMIT 1;

SELECT *
FROM Appointments
WHERE doctor_id IN
(
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);

SELECT
    MONTH(appointment_date) AS Month_Number,
    COUNT(*) AS Total_Visits
FROM Appointments
GROUP BY MONTH(appointment_date);

SELECT
    patient_id,
    DATEDIFF(discharge_date, admission_date) AS Total_Days
FROM Medical_Records;

SELECT
    patient_id,
    DATE_FORMAT(treatment_date, '%d-%m-%Y') AS Treatment_Date
FROM Medical_Records;

SELECT UPPER(name) AS Patient_Name
FROM Patients;

SELECT TRIM(name) AS Doctor_Name
FROM Doctors;

SELECT
    name,
    COALESCE(NULLIF(phone_number, ''), 'Not Available') AS Phone_Number
FROM Patients;

SELECT
    doctor_id,
    COUNT(DISTINCT patient_id) AS Total_Patients,
    RANK() OVER (ORDER BY COUNT(DISTINCT patient_id) DESC) AS Doctor_Rank
FROM Medical_Records
GROUP BY doctor_id;

UPDATE Billing
SET payment_date = CURDATE()
WHERE payment_status = 'Paid';

SELECT
    MONTH(payment_date) AS Month_Number,
    SUM(amount) AS Monthly_Revenue,
    SUM(SUM(amount)) OVER (
        ORDER BY MONTH(payment_date)
    ) AS Cumulative_Revenue
FROM Billing
WHERE payment_status = 'Paid'
GROUP BY MONTH(payment_date);

SELECT
    appointment_id,
    appointment_date,
    COUNT(*) OVER (
        ORDER BY appointment_date, appointment_id
    ) AS Running_Total
FROM Appointments;

SELECT
    P.patient_id,
    P.name,
    CASE
        WHEN COUNT(MR.record_id) > 5 THEN 'High'
        WHEN COUNT(MR.record_id) BETWEEN 3 AND 5 THEN 'Medium'
        ELSE 'Low'
    END AS Patient_Risk_Level
FROM Patients P
LEFT JOIN Medical_Records MR
ON P.patient_id = MR.patient_id
GROUP BY P.patient_id, P.name;

SELECT
    name,
    experience_years,
    CASE
        WHEN experience_years > 15 THEN 'Senior'
        WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
        ELSE 'Junior'
    END AS Doctor_Category
FROM Doctors;