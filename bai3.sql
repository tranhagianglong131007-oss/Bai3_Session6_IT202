
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    room_id INT,
    status ENUM('CONFIRMED','CANCELLED','PENDING'), -- CONFIRMED, CANCELLED, PENDING
    created_at DATE
);

-- dữ liệu mẫu
INSERT INTO Bookings (user_id, room_id, status) VALUES
-- User 1: 12 đơn, 6 CANCELLED  (bị bắt)
(1, 101, 'CANCELLED'),
(1, 102, 'CANCELLED'),
(1, 103, 'CANCELLED'),
(1, 104, 'CANCELLED'),
(1, 105, 'CANCELLED'),
(1, 106, 'CANCELLED'),
(1, 107, 'CONFIRMED'),
(1, 108, 'CONFIRMED'),
(1, 109, 'PENDING'),
(1, 110, 'PENDING'),
(1, 111, 'CONFIRMED'),
(1, 112, 'CONFIRMED'),

-- User 2: 8 đơn, 6 CANCELLED  (không đủ tổng đơn)
(2, 201, 'CANCELLED'),
(2, 202, 'CANCELLED'),
(2, 203, 'CANCELLED'),
(2, 204, 'CANCELLED'),
(2, 205, 'CANCELLED'),
(2, 206, 'CANCELLED'),
(2, 207, 'CONFIRMED'),
(2, 208, 'PENDING'),

-- User 3: 15 đơn, 3 CANCELLED  (không đủ số hủy)
(3, 301, 'CANCELLED'),
(3, 302, 'CANCELLED'),
(3, 303, 'CANCELLED'),
(3, 304, 'CONFIRMED'),
(3, 305, 'CONFIRMED'),
(3, 306, 'CONFIRMED'),
(3, 307, 'PENDING'),
(3, 308, 'PENDING'),
(3, 309, 'CONFIRMED'),
(3, 310, 'CONFIRMED'),
(3, 311, 'CONFIRMED'),
(3, 312, 'CONFIRMED'),
(3, 313, 'CONFIRMED'),
(3, 314, 'PENDING'),
(3, 315, 'PENDING'),

-- User 4: 11 đơn, 7 CANCELLED  (bị bắt)
(4, 401, 'CANCELLED'),
(4, 402, 'CANCELLED'),
(4, 403, 'CANCELLED'),
(4, 404, 'CANCELLED'),
(4, 405, 'CANCELLED'),
(4, 406, 'CANCELLED'),
(4, 407, 'CANCELLED'),
(4, 408, 'CONFIRMED'),
(4, 409, 'CONFIRMED'),
(4, 410, 'PENDING'),
(4, 411, 'PENDING');

SELECT 
    user_id,
    COUNT(*) AS total_orders,
    SUM(CASE 
            WHEN status = 'CANCELLED' THEN 1 
            ELSE 0 
        END) AS cancelled_orders
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE 
                WHEN status = 'CANCELLED' THEN 1 
                ELSE 0 
            END) > 5;
            
/*
Input
	Bảng Bookings:
	user_id
	status (CONFIRMED, CANCELLED, PENDING, …)
	mỗi dòng = 1 đơn đặt phòng
Output
	Danh sách user_id kèm:
	total_orders (tổng đơn)
	cancelled_orders (số đơn bị hủy)
    
sử dụng  CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END
 để biến điều kiện thành số Nếu là CANCELLED trả về 1
							Nếu không trả về 0

*/