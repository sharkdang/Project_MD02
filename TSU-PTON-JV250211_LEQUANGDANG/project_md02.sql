create database Project_MD02;
use Project_MD02;


-- Phần 1: Thao tác với bảng
-- 1. Tạo bảng
-- Tạo bảng khách hàng 
CREATE table customer(
	customer_id varchar(5) primary key not null,
    customer_full_name varchar(100) not null,
    customer_email varchar(100) not null unique ,
    customer_phone varchar(15) not null ,
    customer_address varchar(255) not null
);
-- Tạo bảng đặt phòng
CREATE table room (
	room_id varchar(5) primary key not null ,
    room_type varchar(50) not null,
    room_price decimal (10,2) not null,
    room_status varchar(20) not null ,
    room_area int not null
);
-- Tạo bảng đặt phòng 
CREATE TABLE booking(
	booking_id int primary key auto_increment not null,
    customer_id varchar(5) not null,
    room_id varchar(5) not null,
    check_in_date date not null ,
    check_out_date date not null,
    total_amount decimal(10,2),
    foreign key (customer_id) references customer(customer_id),
    foreign key (room_id) references room(room_id)
);
-- Tạo bảng thanh toán 
create table payment (
	payment_id int primary key auto_increment not null,
    booking_id int not null,
    payment_method varchar(50) not null,
    payment_date date not null,
    payment_amount decimal(10,2) not null,
    foreign key (booking_id) references booking(booking_id)
);
-- 2.Chèn dữ liệu 
INSERT INTO customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address)
VALUES
('C001','Nguyen Anh Tu','tunguyen@example.com',0912345678,'Hanoi,Vietnam'),
('C002','Tran Thi Mai','mai.tran@example.com',0923456789,'Ho Chi Minh,Vietnam'),
('C003','Le Minh Hoang','hoang.le@example.com',0934567890,'Danang,Vietnam'),
('C004','Pham Hoang Nam','nam.pham@example.com',0945678901,'Hue,Vietnam'),
('C005','Vu Minh Thu','thu.vu@example.com',0956789012,'Haiphong,Vietnam'),
('C006','Nguyen Thi Lan','lan.nguyen@example.com',0967890123,'Quangninh,Vietnam'),
('C007','Bui Minh Tuan','tuan.bui@example.com',0978901234,'Bac Giang,Vietnam'),
('C008','Pham Quang Hieu','hieu.pham@example.com',0989012345,'Quang Nam,Vietnam'),
('C009','Le Thi Lan','lan.le@example.com',0990123456,'Da Lat,Vietnam'),
('C010','Nguyen Thi Mai','mai.nguyen@example.com',0901234567,'Can Tho,Vietnam');

INSERT INTO room (room_id, room_type, room_price, room_status, room_area)
VALUES
('R001', 'Single', 100.0, 'Available', 25),
('R002', 'Double', 150.0, 'Booked', 40),
('R003', 'Suite', 250.0, 'Available', 60),
('R004', 'Single', 120.0, 'Booked', 30),
('R005', 'Double', 160.0, 'Available', 35);

INSERT INTO booking (booking_id, customer_id, room_id, check_in_date, check_out_date, total_amount) 
VALUES
(1, 'C001', 'R001', '2025-03-01', '2025-03-05', 400.0),
(2, 'C002', 'R002', '2025-03-02', '2025-03-06', 600.0),
(3, 'C003', 'R003', '2025-03-03', '2025-03-07', 1000.0),
(4, 'C004', 'R004', '2025-03-04', '2025-03-08', 480.0),
(5, 'C005', 'R005', '2025-03-05', '2025-03-09', 800.0),
(6, 'C006', 'R001', '2025-03-06', '2025-03-10', 400.0),
(7, 'C007', 'R002', '2025-03-07', '2025-03-11', 600.0),
(8, 'C008', 'R003', '2025-03-08', '2025-03-12', 1000.0),
(9, 'C009', 'R004', '2025-03-09', '2025-03-13', 480.0),
(10, 'C010', 'R005', '2025-03-10', '2025-03-14', 800.0);

INSERT INTO Payment (payment_id, booking_id, payment_method, payment_date, payment_amount) 
VALUES
(1, 1, 'Cash', '2025-03-05', 400.0),
(2, 2, 'Credit Card', '2025-03-06', 600.0),
(3, 3, 'Bank Transfer', '2025-03-07', 1000.0),
(4, 4, 'Cash', '2025-03-08', 480.0),
(5, 5, 'Credit Card', '2025-03-09', 800.0),
(6, 6, 'Bank Transfer', '2025-03-10', 400.0),
(7, 7, 'Cash', '2025-03-11', 600.0),
(8, 8, 'Credit Card', '2025-03-12', 1000.0),
(9, 9, 'Bank Transfer', '2025-03-13', 480.0),
(10, 10, 'Cash', '2025-03-14', 800.0);

-- 3. Cập nhật dữ liệu 
UPDATE booking b
JOIN room r ON b.room_id = r.room_id
SET b.total_amount = r.room_price * DATEDIFF(b.check_out_date,b.check_in_date)
WHERE r.room_status = 'Booked'
AND b.check_in_date < CURDATE();
-- 4. xóa dữ liệu 
SET SQL_SAFE_UPDATES = 0;
DELETE FROM  payment
WHERE payment_method ='Cash' AND payment_amount <500;

-- Phần 2 Truy vấn dữ liệu 
-- 5.
SELECT customer_id,
		customer_full_name,
		customer_email,
		customer_phone,
		customer_address
FROM customer 
ORDER BY customer_full_name ASC;
-- 6.
SELECT room_id,
		room_type,
        room_price,
        room_area
FROM room
ORDER BY room_price DESC;
-- 7.
SELECT c.customer_id,
		c.customer_full_name,
        b.room_id,
        b.check_in_date,
        b.check_out_date
FROM booking b
JOIN customer c ON b.customer_id = c.customer_id;
-- 8.
SELECT c.customer_id,
		c.customer_full_name,
        p.payment_method,
        p.payment_amount
FROM payment p
JOIN booking b ON p.booking_id = b.booking_id 
JOIN customer c ON c.customer_id = b.customer_id
ORDER BY p.payment_amount DESC;
-- 9.
SELECT * FROM customer
ORDER BY customer_full_name
LIMIT 1,3;
-- 10.
SELECT c.customer_id,
		c.customer_full_name,
        COUNT(b.booking_id) AS total_rooms
FROM customer c
JOIN booking b ON c.customer_id = b.customer_id
JOIN payment p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.customer_full_name
HAVING COUNT(b.booking_id) >= 2
AND SUM(p.payment_amount) > 1000;
-- 11.Tổng tiền thnah toán dưới 1000 và có ít nhất 3 KH đặt
SELECT r.room_id,
		r.room_type,
        r.room_price,
        SUM(p.payment_amount) AS total_payment
FROM room r
JOIN booking b ON r.room_id = b.room_id
JOIn payment p ON b.booking_id = p.booking_id
GROUP BY r.room_id, r.room_type, r.room_price
HAVING SUM(p.payment_amount)<1000 
AND COUNT(DISTINCT b.customer_id) >=3;
-- 12. Tổng tiền thanh toán > 1000
SELECT c.customer_id,
		c.customer_full_name,
		b.room_id,
		SUM(p.payment_amount) AS total_payment
FROM customer c
JOIN booking b ON c.customer_id = b.customer_id
JOIN payment p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.customer_full_name, b.room_id
HAVING SUM(p.payment_amount) > 1000;
-- 13. sắp xếp tăng dần 
SELECT customer_id,
		customer_full_name,
		customer_email,
		customer_phone
FROM customer
WHERE customer_full_name LIKE '%Minh%'
OR customer_address LIKE '%Hanoi%'
ORDER BY customer_full_name ASC;
-- 14. Lấy 5 phòng tiếp theo sau 5 phòng đầu tiên
SELECT room_id,
		room_type,
		room_price
FROM room
ORDER BY room_price DESC
LIMIT 5 OFFSET 5;
-- Phần 3. Tạo view
-- 15.lấy thông tin các phòng và khách hàng đã đặt 
-- với điều kiện ngày nhận phòng nhỏ hơn ngày 2025-03-10. 
CREATE VIEW view_room_customer AS
SELECT r.room_id,
		r.room_type,
        c.customer_id,
        c.customer_full_name
FROM booking b
JOIN room r ON b.room_id = r.room_id
JOIN customer c ON c.customer_id = b.customer_id
WHERE b.check_in_date < '2025-03-10';
-- 16.điều kiện diện tích phòng lớn hơn 30 m²
CREATE VIEW view_customer_room AS
SELECT c.customer_id,
		c.customer_full_name,
        r.room_id,
        r.room_area
FROM room r
JOIN booking b ON b.room_id = r.room_id
JOIN customer c ON c.customer_id = b.customer_id
WHERE r.room_area  > 30 ;
-- Phần 4. Tạo trigger 
-- 17.Kiểm tra dữ liệu mỗi khi chèn bảng 
DELIMITER //
create trigger check_insert_booking 
BEFORE INSERT ON booking
FOR EACH ROW   -- Áp dụng cho từng dòng code
BEGIN	
	-- Kiểm tra ngày nhận phòng lớn hơn ngày trả phòng
	IF NEW.check_in_date > NEW.check_out_date THEN
    -- Phát sinh lỗi
    signal sqlstate '45000'
    SET message_text = 'Ngày đặt phòng không thể sau ngày trả phòng được!';
    END iF;
END //
DELIMITER ;
-- 18.Tự động cập nhật trạng thái phòng thành 'booked'
DELIMITER //
CREATE TRIGGER update_room_status_on_booking
AFTER INSERT ON booking
FOR EACH ROW 
BEGIN
	UPDATE room 
    SET room_status = 'Booked'
    WHERE room_id = NEW.room_id;
END //
DELIMITER ;
-- Phần 6. Tạo stored procedure

-- 19.Thêm mới KH
DELIMITER //
-- Tạo thủ tục thêm mới
create procedure add_customer(
	IN p_customer_id varchar(5),
    IN p_customer_full_name varchar(100),
    IN p_customer_email varchar(100),
    IN p_customer_phone varchar(15),
    IN p_customer_address varchar(250)
)
BEGIN
	-- Thêm dữ liệu vào bảng customer
	INSERT INTO customer(customer_id,
				customer_full_name,
				customer_email,
				customer_phone,
				customer_address)
	VALUES(p_customer_id,
			p_customer_full_name,
            p_customer_email,
            p_customer_phone,
            p_customer_address);
END//
DELIMITER ;

-- Gọi hàm để thêm mới
CALL add_customer('C011','Le Dang','dang@expamle.com','09000000','Thanh hoa Vietnam');

-- Kiểm tra 
SELECT * FROM customer;

-- 20.Tạo thêm 1 thanh toán mới cho 1 lần đặt phòng
DELIMITER //
create procedure add_payment (
	IN p_booking_id int,
    IN p_payment_method varchar(50),
    IN p_payment_amount decimal(10,2),
    IN p_payment_date date 
)
BEGIN
	INSERT INTO payment (booking_id,payment_method,payment_amount,payment_date)
    VALUES (p_booking_id,p_payment_method,p_payment_amount,p_payment_date);
END //
DELIMITER ;
-- Gọi hàm để thêm mới
CAll add_payment(10,'Cash',550,'2025-03-18');

-- Kiểm tra 
SELECT * FROM payment;
