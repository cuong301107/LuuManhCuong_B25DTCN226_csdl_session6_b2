-- Khi nhóm theo hotel_id, mỗi khách sạn chỉ còn một dòng.
-- Nếu thêm các cột không nằm trong hàm tổng hợp (như room_name),

-- cách sửa: 
-- Với truy vấn chỉ lấy hotel_id và MIN(price_per_night), dữ liệu là hợp lệ và không gây lỗi.
use cuonglm;
CREATE TABLE Rooms(
    hotel_id INT PRIMARY KEY,
    price_per_night INT
);
INSERT INTO Rooms (hotel_id, price_per_night) VALUES
(1, 450000),
(2, 820000),
(3, 500000),
(4, 1500000),
(5, 980000),
(6, 520000),
(7, 760000),
(8, 1350000),
(9, 890000),
(10, 640000),
(11, 710000),
(12, 1400000),
(13, 430000),
(14, 870000),
(15, 1150000),
(16, 580000),
(17, 690000),
(18, 720000),
(19, 1250000),
(20, 930000);

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;
