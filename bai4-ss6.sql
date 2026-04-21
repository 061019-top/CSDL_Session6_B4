USE data_ss6;

DROP TABLE IF EXISTS Bookings;
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    status VARCHAR(20),
    total_price DECIMAL(18,2)
);

INSERT INTO Bookings (hotel_id, status, total_price) VALUES
(1, 'COMPLETED', 4000000), (1, 'COMPLETED', 5000000), 
(2, 'COMPLETED', 3500000), (2, 'CANCELLED', 0), (2, 'FAILED', 0),
(3, 'COMPLETED', 1000000), (3, 'COMPLETED', 1500000);

SELECT 
    hotel_id,
    COUNT(booking_id) AS total_successful_bookings,
    AVG(total_price) AS average_revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED' -- lọc đơn huỷ/lỗi
GROUP BY 
    hotel_id  -- gom nhóm những đơn hàng sạch
HAVING 
    COUNT(booking_id) >= 2 -- xét tiêu chí số lượng >= 50 nhưng vì kh đủ 50 dl mẫu lên em để >= 2 
    AND AVG(total_price) > 3000000; -- xét tiêu chí 2 doanh thu TB > 3 triệu
