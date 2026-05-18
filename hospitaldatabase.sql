CREATE DATABASE Hospital_Management;
USE Hospital_Management;



CREATE TABLE Departments (
  Dept_ID INT NOT NULL PRIMARY KEY,
  Dept_Name VARCHAR(50),
  Location VARCHAR(50)
);

CREATE TABLE Insurance_Companies (
  Insurance_ID INT NOT NULL PRIMARY KEY,
  Company_Name VARCHAR(50),
  Contact_Number VARCHAR(15)
);

CREATE TABLE Beds (
  Bed_ID INT NOT NULL PRIMARY KEY,
  Ward_Number VARCHAR(10),
  Bed_Status ENUM('Available','Occupied')
);

CREATE TABLE Doctors (
  Doctor_ID INT NOT NULL PRIMARY KEY,
  Doctor_Name VARCHAR(50),
  Specialization VARCHAR(50),
  Phone VARCHAR(15),
  Email VARCHAR(50) UNIQUE,
  Dept_ID INT,
  FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Patients (
  Patient_ID INT NOT NULL PRIMARY KEY,
  Patient_Name VARCHAR(50),
  Age INT,
  Gender ENUM('Male','Female','Other'),
  Phone VARCHAR(15),
  Address VARCHAR(100)
);

CREATE TABLE Patient_Insurance (
  Patient_ID INT,
  Insurance_ID INT,
  Policy_Number VARCHAR(20),
  PRIMARY KEY (Patient_ID, Insurance_ID),
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
  FOREIGN KEY (Insurance_ID) REFERENCES Insurance_Companies(Insurance_ID)
);

CREATE TABLE Appointments (
  Appointment_ID INT NOT NULL PRIMARY KEY,
  Patient_ID INT,
  Doctor_ID INT,
  Appointment_Date DATE,
  Appointment_Status ENUM('Scheduled','Completed','Cancelled'),
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
  FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

CREATE TABLE Medical_Records (
  Record_ID INT NOT NULL PRIMARY KEY,
  Patient_ID INT,
  Doctor_ID INT,
  Diagnosis VARCHAR(100),
  Treatment VARCHAR(100),
  Record_Date DATE,
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
  FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

CREATE TABLE Doctors_Treatment (
  Treatment_ID INT NOT NULL PRIMARY KEY,
  Patient_ID INT,
  Doctor_ID INT,
  Treatment_Name VARCHAR(100),
  Treatment_Date DATE,
  Treatment_Cost DECIMAL(10,2),
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
  FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

CREATE TABLE Laboratory (
  Lab_ID INT NOT NULL PRIMARY KEY,
  Patient_ID INT,
  Test_Name VARCHAR(50),
  Result VARCHAR(100),
  Test_Date DATE,
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

CREATE TABLE Billing (
  Bill_ID INT NOT NULL PRIMARY KEY,
  Patient_ID INT,
  Amount DECIMAL(10,2),
  Bill_Date DATE,
  Bill_Status ENUM('Paid','Pending'),
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

CREATE TABLE Patient_Bed_Assignment (
  Assignment_ID INT NOT NULL PRIMARY KEY,
  Patient_ID INT,
  Bed_ID INT,
  Admit_Date DATE,
  Discharge_Date DATE,
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
  FOREIGN KEY (Bed_ID) REFERENCES Beds(Bed_ID)
);

-- =========================
-- INSERT DATA
-- =========================

INSERT INTO Departments VALUES
(1,'Cardiology','Block A'),
(2,'Neurology','Block B'),
(3,'Orthopedics','Block C');

INSERT INTO Insurance_Companies VALUES
(1,'HealthSecure','9876543210'),
(2,'MediCare','9123456789');

INSERT INTO Beds VALUES
(1,'W1','Available'),
(2,'W1','Occupied'),
(3,'W2','Available'),
(4,'W2','Occupied');

INSERT INTO Doctors VALUES
(1,'Dr A','Cardiologist','900001','a@h.com',1),
(2,'Dr B','Neurologist','900002','b@h.com',2),
(3,'Dr C','Orthopedic','900003','c@h.com',3);

INSERT INTO Patients VALUES
(1,'Rahul',45,'Male','888888','Delhi'),
(2,'Priya',30,'Female','777777','Mumbai'),
(3,'Aman',25,'Male','666666','Pune'),
(4,'Sneha',55,'Female','999999','Chennai'),
(5,'Karan',65,'Male','555555','Bangalore');

INSERT INTO Patient_Insurance VALUES
(1,1,'POL100'),
(2,2,'POL200'),
(4,1,'POL300'),
(5,2,'POL400');

INSERT INTO Appointments VALUES
(1,1,1,'2026-05-10','Completed'),
(2,2,2,'2026-05-11','Scheduled'),
(3,3,3,'2026-05-12','Cancelled'),
(4,1,2,'2026-05-13','Completed'),
(5,4,1,'2026-05-15','Completed'),
(6,4,2,'2026-05-16','Scheduled'),
(7,5,3,'2026-05-17','Completed');

INSERT INTO Medical_Records VALUES
(1,1,1,'Heart Issue','Medication','2026-05-10'),
(2,2,2,'Migraine','Therapy','2026-05-11'),
(3,4,1,'Blood Pressure','Medication','2026-05-15'),
(4,5,3,'Knee Pain','Physiotherapy','2026-05-17');

INSERT INTO Doctors_Treatment VALUES
(1,1,1,'Angiography','2026-05-11',15000),
(2,2,2,'Brain Scan','2026-05-12',8000),
(3,4,1,'ECG','2026-05-15',4000),
(4,5,3,'Knee Surgery','2026-05-18',25000);

INSERT INTO Laboratory VALUES
(1,1,'Blood Test','Normal','2026-05-09'),
(2,2,'MRI','Mild Issue','2026-05-10'),
(3,4,'ECG','Normal','2026-05-15'),
(4,5,'X-Ray','Minor Fracture','2026-05-17');

INSERT INTO Billing VALUES
(1,1,12000,'2026-05-12','Paid'),
(2,2,7000,'2026-05-13','Pending'),
(3,1,5000,'2026-05-14','Paid'),
(4,4,15000,'2026-05-16','Paid'),
(5,5,3000,'2026-05-17','Pending'),
(6,4,2000,'2026-05-18','Paid');

INSERT INTO Patient_Bed_Assignment VALUES
(1,1,2,'2026-05-10','2026-05-12'),
(2,2,4,'2026-05-11',NULL),
(3,4,1,'2026-05-15','2026-05-17'),
(4,5,3,'2026-05-17',NULL);

-- =========================
-- VIEWS
-- =========================

CREATE VIEW Doctor_Appointment_View AS
SELECT 
    d.Doctor_Name,
    p.Patient_Name,
    a.Appointment_Date,
    a.Appointment_Status
FROM Doctors d
JOIN Appointments a ON d.Doctor_ID = a.Doctor_ID
JOIN Patients p ON p.Patient_ID = a.Patient_ID;

CREATE VIEW Billing_View AS
SELECT 
    p.Patient_Name,
    b.Amount,
    b.Bill_Date,
    b.Bill_Status
FROM Patients p
JOIN Billing b ON p.Patient_ID = b.Patient_ID;

CREATE VIEW Medical_Record_View AS
SELECT 
    p.Patient_Name,
    d.Doctor_Name,
    m.Diagnosis,
    m.Treatment
FROM Medical_Records m
JOIN Patients p ON m.Patient_ID = p.Patient_ID
JOIN Doctors d ON m.Doctor_ID = d.Doctor_ID;

CREATE VIEW Doctor_Treatment_View AS
SELECT 
    d.Doctor_Name,
    p.Patient_Name,
    t.Treatment_Name,
    t.Treatment_Date,
    t.Treatment_Cost
FROM Doctors_Treatment t
JOIN Doctors d ON t.Doctor_ID = d.Doctor_ID
JOIN Patients p ON t.Patient_ID = p.Patient_ID;

CREATE VIEW Laboratory_View AS
SELECT 
    p.Patient_Name,
    l.Test_Name,
    l.Result,
    l.Test_Date
FROM Laboratory l
JOIN Patients p ON l.Patient_ID = p.Patient_ID;

CREATE VIEW Available_Beds_View AS
SELECT 
    Bed_ID,
    Ward_Number,
    Bed_Status
FROM Beds
WHERE Bed_Status = 'Available';

CREATE VIEW Department_Doctor_View AS
SELECT 
    d.Dept_Name,
    doc.Doctor_Name,
    doc.Specialization
FROM Departments d
JOIN Doctors doc ON d.Dept_ID = doc.Dept_ID;

CREATE VIEW Patient_Summary_View AS
SELECT 
    p.Patient_Name,
    COUNT(a.Appointment_ID) AS Appointments,
    IFNULL(SUM(b.Amount),0) AS Total_Bill
FROM Patients p
LEFT JOIN Appointments a ON p.Patient_ID = a.Patient_ID
LEFT JOIN Billing b ON p.Patient_ID = b.Patient_ID
GROUP BY p.Patient_ID;

CREATE VIEW Doctor_Productivity_View AS
SELECT 
    d.Doctor_Name,
    COUNT(a.Appointment_ID) AS Total_Appointments
FROM Doctors d
LEFT JOIN Appointments a ON d.Doctor_ID = a.Doctor_ID
GROUP BY d.Doctor_ID;

CREATE VIEW Bed_Occupancy_View AS
SELECT 
    Ward_Number,
    COUNT(*) AS Total_Beds
FROM Beds
GROUP BY Ward_Number;

CREATE VIEW Revenue_Summary_View AS
SELECT 
    YEAR(Bill_Date) AS Year,
    MONTH(Bill_Date) AS Month,
    SUM(Amount) AS Revenue
FROM Billing
GROUP BY YEAR(Bill_Date), MONTH(Bill_Date);

CREATE VIEW High_Bill_Patients_View AS
SELECT 
    p.Patient_Name,
    SUM(b.Amount) AS Total
FROM Patients p
JOIN Billing b ON p.Patient_ID = b.Patient_ID
GROUP BY p.Patient_ID
HAVING SUM(b.Amount) > 10000;

CREATE VIEW Patient_Average_Bill_View AS
SELECT 
    p.Patient_Name,
    AVG(b.Amount) AS Avg_Bill
FROM Patients p
JOIN Billing b ON p.Patient_ID = b.Patient_ID
GROUP BY p.Patient_ID;

CREATE VIEW Pending_Bills_View AS
SELECT 
    p.Patient_Name,
    b.Amount
FROM Patients p
JOIN Billing b ON p.Patient_ID = b.Patient_ID
WHERE b.Bill_Status = 'Pending';

CREATE VIEW Frequent_Patients_View AS
SELECT 
    p.Patient_Name,
    COUNT(a.Appointment_ID) AS Total_Visits
FROM Patients p
LEFT JOIN Appointments a ON p.Patient_ID = a.Patient_ID
GROUP BY p.Patient_ID
HAVING COUNT(a.Appointment_ID) >= 2;

CREATE VIEW Daily_Hospital_Activity_View AS
SELECT 
    Appointment_Date,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Appointment_Date;


SELECT * FROM Doctor_Appointment_View;

SELECT * FROM Billing_View;

SELECT * FROM Medical_Record_View;

SELECT * FROM Doctor_Treatment_View;

SELECT * FROM Laboratory_View;

SELECT * FROM Available_Beds_View;

SELECT * FROM Department_Doctor_View;

SELECT * FROM Patient_Summary_View;

SELECT * FROM Doctor_Productivity_View;

SELECT * FROM Bed_Occupancy_View;

SELECT * FROM Revenue_Summary_View;

SELECT * FROM High_Bill_Patients_View;

SELECT * FROM Patient_Average_Bill_View;

SELECT * FROM Pending_Bills_View;

SELECT * FROM Frequent_Patients_View;

SELECT * FROM Daily_Hospital_Activity_View;

-- =========================
-- JOINS
-- =========================

SELECT
  p.Patient_Name,
  d.Doctor_Name,
  a.Appointment_Date,
  a.Appointment_Status
FROM Patients p
INNER JOIN Appointments a 
ON p.Patient_ID = a.Patient_ID
INNER JOIN Doctors d 
ON a.Doctor_ID = d.Doctor_ID;

SELECT
  p.Patient_Name,
  b.Amount,
  b.Bill_Status
FROM Patients p
LEFT JOIN Billing b 
ON p.Patient_ID = b.Patient_ID;

SELECT 
  p.Patient_Name, 
  b.Amount
FROM Patients p
LEFT JOIN Billing b 
ON p.Patient_ID = b.Patient_ID

UNION

SELECT 
  p.Patient_Name, 
  b.Amount
FROM Patients p
RIGHT JOIN Billing b 
ON p.Patient_ID = b.Patient_ID;

SELECT
  p.Patient_Name,
  d.Doctor_Name
FROM Patients p
CROSS JOIN Doctors d;

SELECT
  d1.Doctor_Name AS Doctor1,
  d2.Doctor_Name AS Doctor2,
  d1.Dept_ID
FROM Doctors d1
JOIN Doctors d2
ON d1.Dept_ID = d2.Dept_ID
AND d1.Doctor_ID <> d2.Doctor_ID;

SELECT *
FROM Patients
NATURAL JOIN Appointments;

SELECT
  p.Patient_Name,
  b.Amount,
  b.Bill_Status
FROM Patients p
RIGHT JOIN Billing b 
ON p.Patient_ID = b.Patient_ID;

-- =========================
-- GROUP BY QUERIES
-- =========================

SELECT
  p.Patient_Name,
  COUNT(a.Appointment_ID) AS Total_Visits
FROM Patients p
LEFT JOIN Appointments a 
ON p.Patient_ID = a.Patient_ID
GROUP BY p.Patient_ID;

SELECT
  d.Doctor_Name,
  COUNT(a.Appointment_ID) AS Total_Appointments
FROM Doctors d
LEFT JOIN Appointments a 
ON d.Doctor_ID = a.Doctor_ID
GROUP BY d.Doctor_ID;

SELECT
  p.Patient_Name,
  SUM(b.Amount) AS Total_Bill
FROM Patients p
JOIN Billing b 
ON p.Patient_ID = b.Patient_ID
GROUP BY p.Patient_ID;

-- =========================
-- UNION & UNION ALL
-- =========================

SELECT Patient_Name 
FROM Patients

UNION

SELECT Doctor_Name 
FROM Doctors;

SELECT Patient_Name 
FROM Patients

UNION ALL

SELECT Doctor_Name 
FROM Doctors;

-- =========================
-- SUBQUERY
-- =========================

SELECT 
  Patient_ID, 
  Patient_Name
FROM Patients
WHERE Patient_ID IN (
    SELECT Patient_ID 
    FROM Billing
);

-- =========================
-- CAST FUNCTION
-- =========================

SELECT
  Bill_ID,
  Amount,
  CAST(Amount AS UNSIGNED) AS Amount_Int
FROM Billing;

-- =========================
-- CASE STATEMENTS
-- =========================

SELECT
  Patient_Name,
  Age,
  CASE
    WHEN Age < 18 THEN 'Child'
    WHEN Age BETWEEN 18 AND 60 THEN 'Adult'
    ELSE 'Senior'
  END AS Age_Group
FROM Patients;

SELECT
  Bill_ID,
  Amount,
  CASE
    WHEN Amount >= 10000 THEN 'High'
    WHEN Amount >= 5000 THEN 'Medium'
    ELSE 'Low'
  END AS Bill_Category
FROM Billing;

-- =========================
-- VIEW OUTPUTS
-- =========================

SELECT * FROM Doctor_Appointment_View;

SELECT * FROM Billing_View;

SELECT * FROM Patient_Summary_View;

SELECT * FROM Revenue_Summary_View;


SELECT AVG(Daily_Visits) AS Avg_Daily_Appointments
FROM (
    SELECT 
      Appointment_Date, 
      COUNT(*) AS Daily_Visits
    FROM Appointments
    GROUP BY Appointment_Date
) AS temp;

SELECT AVG(Appointment_Count) AS Avg_Appointments_Per_Patient
FROM (
    SELECT 
      Patient_ID, 
      COUNT(*) AS Appointment_Count
    FROM Appointments
    GROUP BY Patient_ID
) AS temp;



SELECT 
  Doctor_ID, 
  COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY Doctor_ID
HAVING COUNT(*) >= 1;

SELECT 
  Patient_ID, 
  SUM(Amount) AS Total_Bill
FROM Billing
GROUP BY Patient_ID
HAVING SUM(Amount) > 10000;

SELECT 
  Patient_ID, 
  AVG(Amount) AS Avg_Bill
FROM Billing
GROUP BY Patient_ID
HAVING AVG(Amount) > 5000;

SELECT 
  Doctor_ID, 
  SUM(Treatment_Cost) AS Total_Earnings
FROM Doctors_Treatment
GROUP BY Doctor_ID
HAVING SUM(Treatment_Cost) > 5000;

-- =========================
-- CASE CLAUSE QUERIES
-- =========================

-- Patient Age Category
SELECT
    Patient_Name,
    Age,
    CASE
        WHEN Age < 18 THEN 'Child'
        WHEN Age BETWEEN 18 AND 60 THEN 'Adult'
        ELSE 'Senior Citizen'
    END AS Age_Category
FROM Patients;

-- Billing Amount Category
SELECT
    Bill_ID,
    Patient_ID,
    Amount,
    CASE
        WHEN Amount >= 10000 THEN 'High Bill'
        WHEN Amount >= 5000 THEN 'Medium Bill'
        ELSE 'Low Bill'
    END AS Bill_Type
FROM Billing;

-- Appointment Status Message
SELECT
    Appointment_ID,
    Appointment_Status,
    CASE
        WHEN Appointment_Status = 'Completed' THEN 'Visited'
        WHEN Appointment_Status = 'Scheduled' THEN 'Upcoming'
        ELSE 'Cancelled Visit'
    END AS Appointment_Remark
FROM Appointments;

-- Bed Availability Status
SELECT
    Bed_ID,
    Ward_Number,
    CASE
        WHEN Bed_Status = 'Available' THEN 'Ready for Patient'
        ELSE 'Currently Occupied'
    END AS Bed_Remark
FROM Beds;

-- Doctor Department Category
SELECT
    Doctor_Name,
    Specialization,
    CASE
        WHEN Dept_ID = 1 THEN 'Heart Specialist'
        WHEN Dept_ID = 2 THEN 'Brain Specialist'
        WHEN Dept_ID = 3 THEN 'Bone Specialist'
        ELSE 'General'
    END AS Department_Type
FROM Doctors;



-- UNION
SELECT Patient_Name AS Name
FROM Patients

UNION

SELECT Doctor_Name AS Name
FROM Doctors;

-- UNION ALL
SELECT Patient_Name AS Name
FROM Patients

UNION ALL

SELECT Doctor_Name AS Name
FROM Doctors;

SELECT Patient_ID
FROM Patients
WHERE Patient_ID IN (
    SELECT Patient_ID
    FROM Billing
);

SELECT Patient_ID, Patient_Name
FROM Patients
WHERE Patient_ID NOT IN (
    SELECT Patient_ID
    FROM Billing
);

SELECT Patient_ID
FROM Appointments

UNION

SELECT Patient_ID
FROM Billing;

SELECT DISTINCT Patient_ID
FROM Appointments
WHERE Patient_ID IN (
    SELECT Patient_ID
    FROM Billing
);


SELECT DISTINCT Patient_ID
FROM Appointments
WHERE Patient_ID NOT IN (
    SELECT Patient_ID
    FROM Billing
);