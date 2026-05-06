CREATE DATABASE IF NOT EXISTS RikkeiClinicDB;
USE RikkeiClinicDB;

DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Employees;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

INSERT INTO Patients VALUES
(1, 'Nguyen Van An'),
(2, 'Tran Thi Binh');

INSERT INTO Employees
VALUES(101, 'Dr A'),
      (102, 'Dr B');

INSERT INTO Appointments
VALUES(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
      (105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
      (106, 1, 101, '2026-05-02 10:00:00', 'Cancelled');

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';

    SELECT 
        CASE 
            WHEN ROW_COUNT() = 0 
                THEN 'Chi duoc huy lich Pending hoac lich khong ton tai'
            ELSE 'Huy lich thanh cong'
        END AS message;

END //

DELIMITER ;

CALL CancelAppointment(104);
CALL CancelAppointment(105);
CALL CancelAppointment(106);

SELECT * FROM Appointments;