create database preceptrion
use preceptrion

create table Doctor (
id int primary key , 
phone varchar(10),
name varchar(50),
email varchar (50) ,
year_Exp int ,
speciality varchar(10)
)
create table patient (
UR_number int primary key ,
address varchar (50),
age int ,
name varchar(50),
phone varchar (50) ,
email varchar (50) ,
card_number int ,
doctor_id int Foreign Key REFERENCES  Doctor(id) 
)
create table company (
name varchar(10) primary key,
address varchar(10) ,
phone varchar(10)
)

create table drug(
trade_name varchar (10) primary key ,
drug_strength varchar(10),
company_name varchar(10) Foreign Key REFERENCES company(name)  ON DELETE CASCADE
) 
create table give(
doctor_id int Foreign Key REFERENCES  Doctor(id),
patient_id int Foreign Key REFERENCES  patient (UR_number),
trade_name varchar (10) Foreign Key REFERENCES drug(trade_name) ,
date datetime ,
quantity int )



INSERT INTO Doctor 
VALUES 
(1, '0100000001', 'Dr. Ahmed Ali', 'ahmed@example.com', 10, 'Cardio'),
(2, '0100000002', 'Dr. Sara Hassan', 'sara@example.com', 7, 'Neuro'),
(3, '0100000003', 'Dr. Mona Adel', 'mona@example.com', 5, 'Derm');

INSERT INTO patient 
VALUES
(1001, 'Cairo', 30, 'Ali Mohamed', '0111111111', 'ali@gmail.com', 5551, 1),
(1002, 'Giza', 25, 'Nour Adel', '0122222222', 'nour@gmail.com', 5552, 2),
(1003, 'Alex', 40, 'Khaled Omar', '0103333333', 'khaled@gmail.com', 5553, 1);

INSERT INTO company 
VALUES
('Pfizer', 'USA', '100000'),
('Napro', 'Egypt', '200000'),
('Roche', 'Swiss', '300000');

INSERT INTO drug
VALUES
('Panadol', '500mg', 'Pfizer'),
('Cataflam', '50mg', 'Napro'),
('Aspirin', '100mg', 'Roche');


INSERT INTO give 
VALUES
(1, 1001, 'Panadol', '2025-01-01', 2),
(2, 1002, 'Cataflam', '2025-01-05', 1),
(1, 1003, 'Aspirin', '2025-01-10', 3),
(3, 1002, 'Panadol', '2025-01-12', 1);

-- 1. SELECT: Retrieve all columns from the Doctor table.
select * from Doctor

--2. ORDER BY: List patients in the Patient table in ascending order of their ages.
--3. OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record.
select * from patient 
order by age ASC
OFFSET (5) ROWS
FETCH NEXT 10 ROWS ONLY

--SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
select top(5)* 
from Doctor 

--SELECT DISTINCT: Get a list of unique address from the Patient table.
select DISTINCT [address]
from [dbo].[patient]

--WHERE: Retrieve patients from the Patient table who are aged 25.
select *
from [dbo].[patient]
where [age] = 25

--NULL: Retrieve patients from the Patient table whose email is not provided.
select *
from [dbo].[patient]
where [email] is null

--AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'.
select *
from [dbo].[Doctor]
where [year_Exp] > 5 and [speciality] = 'Cardiology'

--IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'.
select *
from [dbo].[Doctor]
where  [speciality] in ( 'Dermatology' , 'Oncology')

--BETWEEN: Retrieve patients from the Patient table whose ages are between 18 and 30.
select *
from [dbo].[patient]
where [age] between 18 and 30

--LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
select *
from [dbo].[Doctor]
where [name] LIKE 'Dr%'

--Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
select name as DoctorName, email as DoctorEmail
from [dbo].[Doctor]

--Joins: Retrieve all prescriptions with corresponding patient names.
SELECT 
    p.name ,
    g.trade_name,
    g.date,
    g.quantity
FROM give g
JOIN patient p
    ON g.patient_id = p.UR_number;

--GROUP BY: Retrieve the count of patients grouped by their cities.
select [address] , count(*) as  count
from patient
group by [address]

--HAVING: Retrieve cities with more than 3 patients.
select [address] , count(*) as  count
from patient
group by [address]
HAVING COUNT(*) > 3

--GROUPING SETS: Retrieve counts of patients grouped by cities and ages.
SELECT address, age, COUNT(*) AS count
FROM patient
GROUP BY GROUPING SETS (
    (address),
    (age)
);
--CUBE: Retrieve counts of patients considering all possible combinations of city and age.
SELECT address, age, COUNT(*) AS count
FROM patient
GROUP BY CUBE (address, age);

--ROLLUP: Retrieve counts of patients rolled up by city.
SELECT address, COUNT(*) AS count
FROM patient
GROUP BY ROLLUP (address);

--EXISTS: Retrieve patients who have at least one prescription.
SELECT *
FROM patient p
WHERE EXISTS (
    SELECT 1
    FROM give g
    WHERE g.patient_id = p.UR_number
);
--UNION: Retrieve a combined list of doctors and patients.
SELECT name, email, phone
FROM Doctor
UNION
SELECT name, email, phone
FROM patient;

--Common Table Expression (CTE): Retrieve patients along with their doctors using a CTE.
WITH PatientDoctor AS (
    SELECT 
        p.name AS PatientName,
        d.name AS DoctorName,
        p.address,
        p.age,
        p.phone AS PatientPhone
    FROM patient p
    JOIN Doctor d
        ON p.doctor_id = d.id
)
SELECT *
FROM PatientDoctor;


--INSERT: Insert a new doctor into the Doctor table.
INSERT INTO Doctor (id, phone, name, email, year_Exp, speciality)
VALUES (4, '0100000004', 'Dr. Hany Sami', 'hany@example.com', 8, 'ENT');

--INSERT Multiple Rows: Insert multiple patients into the Patient table.
INSERT INTO patient (UR_number, address, age, name, phone, email, card_number, doctor_id)
VALUES
(1004, 'Cairo', 28, 'Sara Mohamed', '0114444444', 'sara@gmail.com', 5554, 2),
(1005, 'Giza', 35, 'Omar Ali', '0125555555', 'omar@gmail.com', 5555, 1),
(1006, 'Alex', 22, 'Laila Hassan', '0106666666', 'laila@gmail.com', 5556, 3),
(1007, 'Cairo', 40, 'Hussein Adel', '0117777777', 'hussein@gmail.com', 5557, 1);

--UPDATE: Update the phone number of a doctor.
UPDATE Doctor
SET phone = '0109999999'
WHERE id = 4; 

--UPDATE JOIN: Update the city of patients who have a prescription from a specific doctor.

UPDATE p
SET p.address = 'New Cairo'
FROM patient p
JOIN give g
ON p.UR_number = g.patient_id
WHERE g.doctor_id = 1;

--DELETE: Delete a patient from the Patient table.

delete from Patient
where [UR_number] = 1004

--Transaction: Insert a new doctor and a patient, ensuring both operations succeed or fail together.
BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO Doctor (id, phone, name, email, year_Exp, speciality)
    VALUES (5, '0108888888', 'Dr. Karim Nabil', 'karim@example.com', 6, 'ENT');

    INSERT INTO patient (UR_number, address, age, name, phone, email, card_number, doctor_id)
    VALUES (1008, 'Cairo', 29, 'Mona Khaled', '0118888888', 'mona@gmail.com', 5558, 5);
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT ' error' + ERROR_MESSAGE();
END CATCH;

--View: Create a view that combines patient and doctor information for easy access.
CREATE VIEW PatientDoctorView AS
SELECT 
    p.UR_number,
    p.name AS PatientName,
    p.address,
    p.phone AS PatientPhone,
    d.name AS DoctorName,
    d.speciality
FROM patient p
JOIN Doctor d
    ON p.doctor_id = d.id;

SELECT * FROM PatientDoctorView;

--Index: Create an index on the 'phone' column of the Patient table to improve search performance.
CREATE INDEX IDX_PatientPhone
ON patient(phone);

--Backup: Perform a backup of the entire database to ensure data safety.

BACKUP DATABASE preceptrion
TO DISK = 'D:\Database'
WITH FORMAT,
     MEDIANAME = 'PreceptrionBackup',
     NAME = 'Full Backup of Preceptrion';

