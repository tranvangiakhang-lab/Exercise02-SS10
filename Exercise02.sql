CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

INSERT INTO Patients (Name, Phone, Address) VALUES
('Nguyen Van A', '0912345678', 'HCM'),
('Tran Thi B', '0987654321', 'Ha Noi'),
('Le Van C', '0933334444', 'Da Nang'),
('Pham Thi D', '0977778888', 'Can Tho');

SELECT * FROM Patients WHERE Phone = '0912345678';

EXPLAIN SELECT * FROM Patients WHERE Phone = '0912345678';

CREATE INDEX idx_phone ON Patients (Phone);

SELECT * FROM Patients WHERE Phone = '0912345678';

EXPLAIN SELECT * FROM Patients WHERE Phone = '0912345678';

INSERT INTO Patients (Name, Phone, Address) VALUES
('TestName1', '0911111111', 'Hue'),
('TestName2', '0922222222', 'Quang Nam'),
('TestName3', '0933333333', 'Hai Phong');
