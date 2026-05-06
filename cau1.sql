create database cau1;
use cau1;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending' -- 'Pending', 'Completed', 'Cancelled'
);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status)
VALUES
	(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
	(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
	(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');
    
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id;
END //

DELIMITER ;


-- Phần A
call CancelAppointment(105);
select * from Appointments;
-- lỗi ở đây sẽ là có đơn status là completed nhưng vẫn có thể bị ghi đè thành cancelled
-- điều này sai với thực tế

-- Phần B: sửa
drop procedure if exists CancelAppointment;
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id and status <> 'COMPLETED';
END //

DELIMITER ;
call CancelAppointment(105);
select * from Appointments;
-- lệnh vẫn chạy nma 0 cột nào ảnh hưởng nghĩa là cột status completed vẫn giữ nguyên
call CancelAppointment(104);  -- lệnh chạy và hiện kết quả bth
select * from Appointments;