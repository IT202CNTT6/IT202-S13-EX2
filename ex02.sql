-- PHẦN A: PHÂN TÍCH LỖI
UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104;
-- Giải thích: Phải dùng đối tượng OLD vì nó đại diện cho trạng thái hiện tại của bản ghi trước khi cập nhật. 
-- Việc dùng NEW sẽ khiến trigger kiểm tra giá trị sắp thay đổi, dẫn đến chặn cả những cập nhật hợp lệ sang 'Completed'.

-- PHẦN B: SỬA CHỮA MÃ NGUỒN
DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Chặn thao tác nếu trạng thái hiện tại (OLD) đã là 'Completed'
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không được phép thay đổi thông tin của lịch khám đã hoàn tất!';
    END IF;
END //

DELIMITER ;