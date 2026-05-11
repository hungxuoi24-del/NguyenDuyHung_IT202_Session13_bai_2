CREATE DATABASE session13_bai2;
USE session13_bai2;

CREATE TABLE Appointments (
	appointment_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    status VARCHAR(20) CHECK(status IN ('Pending', 'Completed', 'Cancelled'))
);

INSERT INTO Appointments
VALUES
(101, 'Nguyen Van A', 'Pending'),
(102, 'Tran Thi B', 'Completed'),
(103, 'Le Van C', 'Cancelled'),
(104, 'Pham Thi D', 'Pending');

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN 
	IF
    NEW.status = 'Completed' THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: không được phép thao tác trên lịch khám này';
	END IF;
END // 
DELIMITER ;

-- Phần A 
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
-- Phải dùng OLD vì dữ liệu trước khi UPDATE xảy ra. 
-- Cần kiểm tra xem lịch khám trước đó đã là 'Completed' chưa để ngăn sửa đổi các hồ sơ đã đóng.

-- Phần B
DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW 
BEGIN 
	IF OLD.status = 'Completed' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: không được phép thao tác trên lịch khám này! ';
        END IF;
END //
DELIMITER ;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

