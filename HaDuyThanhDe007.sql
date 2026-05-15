DROP DATABASE PhongKham;
CREATE DATABASE PhongKham;
USE PhongKham;

-- PHẦN 1: DDL – THIẾT KẾ CSDL (15 ĐIỂM)
CREATE TABLE PATIENTS (
	patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(20) NOT NULL,
    phone_number VARCHAR(10) NOT NULL,
    gender ENUM('Female', 'Male') NOT NULL,
    date_of_birth DATE CHECK(date_of_birth < '2026-5-15')
);

CREATE TABLE DOCTORS (
	doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(20) NOT NULL,
    specialty VARCHAR(20) NOT NULL,
    phone_number VARCHAR(10) NOT NULL UNIQUE,
    rating DECIMAL(10, 1) DEFAULT 5.0
);

CREATE TABLE APPOINTMENTS (
	appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_time DATETIME,
    fee INT CHECK(fee > 0) NOT NULL, 
    status ENUM('Booked', 'Completed', 'Cancelled'),
    FOREIGN KEY (patient_id) REFERENCES PATIENTS(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES DOCTORS(doctor_id)
);

CREATE TABLE VISIT_LOG (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    record_id INT NOT NULL,
    doctor_id INT,
    log_time DATETIME, 
    note TEXT,
    FOREIGN KEY (doctor_id) REFERENCES DOCTORS(doctor_id)
);

CREATE TABLE MEDICAL_RECORDS (
	record_id INT PRIMARY KEY,
    appointment_id INT,
    symptoms VARCHAR(100) NOT NULL,
    diagnosis VARCHAR(100) NOT NULL,
    prescription TEXT,
    record_date DATETIME,
	FOREIGN KEY (appointment_id) REFERENCES APPOINTMENTS(appointment_id)
);

-- PHẦN 2: DML – INSERT, UPDATE, DELETE (25 ĐIỂM)
-- Câu 1 – INSERT (15 điểm)
INSERT INTO PATIENTS(patient_id, full_name, phone_number, gender, date_of_birth) VALUES
(1, 'Nguyen Thi Lan', '0901234567', 'Female', '1999-1-3'),
(2, 'Tran Van Minh', '0902345678', 'Male', '1996-11-25'),
(3, 'Le Hoai Phuong','0913456789', 'Female', '2001-8-7'),
(4, 'Pham Duc Anh', '0984567890', 'Male', '1998-1-19'),
(5, 'Hoang Ngoc Mai', '0975678901', 'Female', '2000-9-30');

INSERT INTO DOCTORS(doctor_id, full_name, specialty, phone_number, rating) VALUES
(1, 'BS. Nguyen Van Hai', 'Noi', '0931112223', 4.8),
(2, 'BS. Tran Thu Ha', 'Nhi', '0932223334', 5.0),
(3, 'BS. Le Quoc Tuan', 'Ngoai', '0933334445', 4.6),
(4, 'BS. Pham Minh Chau', 'Da lieu', '0934445556', '4.9'),
(5, 'BS. Hoang Gia Bao', 'Tim mach', '0935556667', '4.7');

INSERT INTO APPOINTMENTS(appointment_id, patient_id, doctor_id, appointment_time, fee, status) VALUES
(7001, 1, 1, '2024-5-20 8:00', 200000, 'Booked'),
(7002, 2, 2, '2024-5-20 9:30', 250000, 'Completed'),
(7003, 3, 3, '2024-5-20 10:15', 300000, 'Booked'),
(7004, 4, 5, '2024-5-21 7:00', 350000, 'Completed'),
(7005, 5, 4, '2024-5-21 8:45', 220000, 'Cancelled');

INSERT INTO MEDICAL_RECORDS(record_id, appointment_id, symptoms, diagnosis, prescription, record_date) VALUES
(8001, 7002, 'Sốt cao, ho', 'Viêm họng', 'Paracetamol + siro ho', '2024-5-20 10:00'),
(8002, 7004, 'Đau ngực nhẹ', 'Theo dõi tim mạch', 'Vitamin + tái khám', '2024-5-21 8:00'),
(8003, 7001, 'Đau bụng', 'Rối loạn tiêu hóa', 'Men tiêu hóa', '2024-5-20 9:00'),
(8004, 7003, 'Đau vai gáy', 'Căng cơ', 'Giảm đau + nghỉ ngơi', '2024-5-20 11:00'),
(8005, 7005, 'Ngứa da', 'Dị ứng', 'Thuốc bôi ngoài da', '2024-5-20 9:00');

INSERT INTO VISIT_LOG(log_id, record_id, doctor_id, log_time, note) VALUES
(1, 8003, 1, '2024-5-20 9:05', 'Đã khám lần đầu'),
(2, 8001, 2, '2024-5-20 10:05', 'Hoàn tất khám'),
(3, 8004, 3, '2024-5-20 11:10', 'Tư vấn vật lý trị liệu'),
(4, 8002, 5, '2024-5-21 8:10', 'Hướng dẫn tái khám'),
(5, 8005, 4, '2024-5-21 9:05', 'Bệnh nhân hủy hẹn');

SELECT * FROM APPOINTMENTS;
SELECT * FROM VISIT_LOG;

UPDATE APPOINTMENTS
SET fee = fee * 1.1
WHERE status = 'Completed' OR YEAR(appointment_time) < 2000;

DELETE FROM VISIT_LOG
WHERE log_time < '2024-5-20';

-- PHẦN 3: TRUY VẤN CƠ BẢN (15 ĐIỂM)
SELECT full_name, specialty, rating FROM DOCTORS
WHERE rating > 4.7 OR specialty = 'Nhi';

SELECT full_name, phone_number FROM PATIENTS
WHERE date_of_birth BETWEEN '1998-01-01' AND '2001-12-31' AND phone_number LIKE '%090%';

SELECT appointment_id, appointment_time, fee FROM APPOINTMENTS
ORDER BY fee DESC
LIMIT 2 OFFSET 2;

-- PHẦN 4: TRUY VẤN NÂNG CAO (15 ĐIỂM)
SELECT p.full_name AS 'Tên Bênh Nhân', d.full_name AS 'Tên Bác Sĩ', 
	d.specialty AS 'Tên Khoa', a.fee AS 'Phí Khám', 
	a.appointment_time AS 'Thời Điểm Hẹn Khám'
FROM APPOINTMENTS AS a
JOIN DOCTORS AS d
ON a.doctor_id = d.doctor_id
JOIN PATIENTS AS p
ON a.patient_id = p.patient_id;

SELECT d.full_name AS 'Tên Bác Sĩ', 
	SUM(fee) AS 'Tổng Chi Phí' 
FROM DOCTORS AS d
JOIN APPOINTMENTS AS a
ON d.doctor_id = a.doctor_id
WHERE status = 'Completed'
GROUP BY d.full_name
HAVING SUM(fee) > 500000;
-- Không có tổng lớn hơn 500.000 như đề bài yêu cầu nên không hiện thị được

SELECT doctor_id AS 'ID', full_name AS 'Tên Bác Sĩ',
	rating AS 'Đánh Giá' FROM DOCTORS
ORDER BY rating DESC;
-- Những bác sĩ có điểm đánh giá cao nhất được sắp xếp từ cao xuống thấp

-- PHẦN 5: INDEX & VIEW (10 ĐIỂM)
CREATE INDEX id_appointments ON APPOINTMENTS(status, fee);

CREATE VIEW v_doctor AS (
	SELECT d.full_name, 
		SUM(fee), 
		COUNT(appointment_id) 
	FROM APPOINTMENTS AS a
    JOIN DOCTORS AS d
    ON a.doctor_id = d.doctor_id
    WHERE a.status != 'Cancelled'
    GROUP BY d.full_name
);
SELECT * FROM v_doctor;