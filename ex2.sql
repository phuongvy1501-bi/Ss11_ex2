-- Phần A: Phân tích
-- CALL AddInventory(10, -500);
-- # Giải thích: Thủ tục cũ không kiểm tra điều kiện số lượng nhập,
-- nên khi nhập số âm, hệ thống vẫn cộng dồn => thực chất trừ kho.

-- Phần B: Sửa chữa mã nguồn
DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Kiểm tra số lượng nhập phải > 0
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    ELSE
        -- Nếu nhập số lượng <= 0 thì báo lỗi, không cập nhật
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Số lượng nhập kho phải lớn hơn 0';
    END IF;
END //

DELIMITER ;
