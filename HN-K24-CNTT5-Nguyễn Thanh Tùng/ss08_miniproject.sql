USE mini_project_ss08;

-- Xóa bảng nếu đã tồn tại (để chạy lại nhiều lần)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS guests;

-- Bảng khách hàng
CREATE TABLE guests (
    guest_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_name VARCHAR(100),
    phone VARCHAR(20)
);

-- Bảng phòng
CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_type VARCHAR(50),
    price_per_day DECIMAL(10,0)
);

-- Bảng đặt phòng
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

INSERT INTO guests (guest_name, phone) VALUES
('Nguyễn Văn An', '0901111111'),
('Trần Thị Bình', '0902222222'),
('Lê Văn Cường', '0903333333'),
('Phạm Thị Dung', '0904444444'),
('Hoàng Văn Em', '0905555555');

INSERT INTO rooms (room_type, price_per_day) VALUES
('Standard', 500000),
('Standard', 500000),
('Deluxe', 800000),
('Deluxe', 800000),
('VIP', 1500000),
('VIP', 2000000);

INSERT INTO bookings (guest_id, room_id, check_in, check_out) VALUES
(1, 1, '2024-01-10', '2024-01-12'), -- 2 ngày
(1, 3, '2024-03-05', '2024-03-10'), -- 5 ngày
(2, 2, '2024-02-01', '2024-02-03'), -- 2 ngày
(2, 5, '2024-04-15', '2024-04-18'), -- 3 ngày
(3, 4, '2023-12-20', '2023-12-25'), -- 5 ngày
(3, 6, '2024-05-01', '2024-05-06'), -- 5 ngày
(4, 1, '2024-06-10', '2024-06-11'); -- 1 ngày
--   I,
-- 1,
SELECT guest_name, phone FROM guests;
-- 2,
SELECT room_type from rooms;
-- 3,
SELECT room_type, price_per_day FROM rooms ORDER BY price_per_day ASC;
-- 4,
SELECT room_id, room_type, price_per_day FROM rooms WHERE price_per_day > 1000000;
-- 5,
SELECT * FROM bookings WHERE check_in >= '2024-01-01' AND check_in < '2025-01-01';
-- 6,
SELECT room_type, COUNT(*) AS total_rooms FROM rooms GROUP BY room_type;
--   II,
-- 1.
SELECT
    b.booking_id,
    g.guest_name,
    r.room_type,
    b.check_in
FROM bookings b JOIN guests g ON g.guest_id = b.guest_id JOIN rooms  r ON r.room_id  = b.room_id ORDER BY b.check_in;
-- 2.
SELECT
    g.guest_id,
    g.guest_name,
    COUNT(b.booking_id) AS total_bookings
FROM guests g LEFT JOIN bookings b ON b.guest_id = g.guest_id GROUP BY g.guest_id, g.guest_name;

-- 3.
SELECT
    b.booking_id,
    r.room_type,
    DATEDIFF(b.check_out, b.check_in) AS days_stayed,
    r.price_per_day,
    DATEDIFF(b.check_out, b.check_in) * r.price_per_day AS revenue
FROM bookings b JOIN rooms r ON r.room_id = b.room_id;
-- 4.
SELECT
    r.room_type,
    SUM(DATEDIFF(b.check_out, b.check_in) * r.price_per_day) AS total_revenue
FROM bookings b JOIN rooms r ON r.room_id = b.room_id GROUP BY r.room_type ORDER BY total_revenue DESC;
-- 5.
SELECT
    g.guest_id,
    g.guest_name,
    COUNT(b.booking_id) AS total_bookings
FROM guests g JOIN bookings b ON b.guest_id = g.guest_id GROUP BY g.guest_id, g.guest_name HAVING COUNT(b.booking_id) >= 2;
-- 6.
SELECT
    r.room_type,
    COUNT(*) AS total_bookings
FROM bookings b JOIN rooms r ON r.room_id = b.room_id GROUP BY r.room_type ORDER BY total_bookings DESC
LIMIT 1;
  -- PHẦN III
-- 1.
SELECT room_id, room_type, price_per_day FROM rooms WHERE price_per_day > (SELECT AVG(price_per_day) FROM rooms);
-- 2.
SELECT guest_id, guest_name, phone FROM guests WHERE guest_id NOT IN (SELECT DISTINCT guest_id FROM bookings);
-- 3.
SELECT r.room_id, r.room_type, r.price_per_day, t.total_bookings FROM rooms r
JOIN (
    SELECT room_id, COUNT(*) AS total_bookings
    FROM bookings
    GROUP BY room_id
    ORDER BY total_bookings DESC
    LIMIT 1
) t ON t.room_id = r.room_id;



