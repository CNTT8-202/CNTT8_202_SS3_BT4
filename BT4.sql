CREATE DATABASE BT4;
USE BT4;

-- Tạo bảng ORDERS
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    Status VARCHAR(20),
    isDeleted TINYINT(1) DEFAULT 0
);

-- Dữ liệu mẫu
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- Truy vấn đơn hàng hợp lệ (không lấy đơn đã xóa)
SELECT *	
FROM ORDERS
WHERE isDeleted = 0;

-- PP1 HARD DELETE - XÓA TOÀN BỘ DỮ LIỆU GIẢI PHÓNG DUNG LƯỢNG TỐT, TỐC ĐỘ TRUY VẤN NHANH, NHƯNG KHÔNG MÒ LẠI ĐƯỢC LỊCH SỬ CHO KẾ TOÁN
DELETE FROM ORDERS
WHERE Status = 'Canceled';

-- PP2 SOFT DELETE - XÓA TẠM THỜI, ẨN KHỎI MÁY CHỦ NHƯNG CÒN GIỮ LẠI TRONG KHO NHƯNG KHI CẦN TRUY XUẤT DỮ LIỆU CŨ VẪN TÌM LẠI ĐƯỢC, TỐC ĐỘ TRUY XUẤT CHẬM HƠN, TỐN DUNG LƯỢNG HƠN CHO BỘ NHỚ NHƯNG NGƯỢC LẠI LẠI TỐT HƠN MỘT HỆ THỐNG CÓ QUY MÔ LỚN VÌ DÒ LẠI ĐƯỢC HÀNG HÓA ĐƠN HÀNG ĐÃ XÓA
UPDATE ORDERS
SET isDeleted = 1
WHERE Status = 'Canceled';

-- LỌC LẠI DỮ LIỆU ĐÃ XÓA BẰNG SOFT DELETE
SELECT *	
FROM ORDERS
WHERE isDeleted = 1;