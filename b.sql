-- Xác định đầu vào và đầu ra

-- Đầu vào:
-- Tổng chi phí khám chữa bệnh
-- Diện bệnh nhân (BHYT, VIP, THUONG)

-- Đầu ra:
-- Số tiền cuối cùng phải thanh toán
-- Thông báo trạng thái xử lý

-- Loại tham số phù hợp:
-- IN: dùng để nhận dữ liệu đầu vào
-- OUT: dùng để trả kết quả tính toán và thông báo ra ngoài procedure

-- Giải pháp và các bước thực hiện
-- Bước 1:
-- Tạo procedure nhận tham số là:Tổng chi phí,Diện bệnh nhân

-- Bước 2:
-- Kiểm tra dữ liệu Nếu tổng chi phí nhỏ hơn 0:
-- Tiền phải thu = 0
-- Trả thông báo lỗi

-- Bước 3:
-- Nếu dữ liệu hợp lệ:
-- BHYT → thu 20%
-- VIP → giảm 10%
-- THUONG → thu 100%

-- Bước 4:
-- Trả kết quả và thông báo hoàn tất

-- triển khai mã nguồn
DELIMITER //

CREATE PROCEDURE CalculateDischargeFee(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        IF p_patient_type = 'BHYT' THEN
            SET p_final_amount = p_total_cost * 0.2;
        ELSEIF p_patient_type = 'VIP' THEN
            SET p_final_amount = p_total_cost * 0.9;
        ELSE
            SET p_final_amount = p_total_cost;
        END IF;
        SET p_message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;

-- test casse

CALL CalculateDischargeFee(2000000,'BHYT',@amount,@msg);
SELECT @amount, @msg;

CALL CalculateDischargeFee(2000000,'VIP',@amount,@msg);
SELECT @amount, @msg;

CALL CalculateDischargeFee(2000000,'THUONG',@amount,@msg);
SELECT @amount, @msg;

CALL CalculateDischargeFee(-500000,'VIP',@amount,@msg);
SELECT @amount, @msg;
