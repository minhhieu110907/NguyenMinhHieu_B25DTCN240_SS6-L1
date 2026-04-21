CREATE DATABASE booking_management;
USE booking_management;

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    city VARCHAR(50),
    status VARCHAR(20),
    total_price DECIMAL(10,2)
);

INSERT INTO Bookings (id, city, status, total_price) VALUES
(1, 'Hanoi', 'COMPLETED', 200.00),
(2, 'Hanoi', 'COMPLETED', 150.00),
(3, 'Hanoi', 'CANCELLED', 100.00),
(4, 'HCM', 'COMPLETED', 300.00),
(5, 'HCM', 'COMPLETED', 0.00),
(6, 'HCM', 'PENDING', 50.00),
(7, 'Danang', 'COMPLETED', 0.00),
(8, 'Danang', 'COMPLETED', 0.00),
(9, 'Danang', 'CANCELLED', 200.00),
(10, 'Hue', 'COMPLETED', 500.00);

SELECT city, SUM(total_price)AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

-- LỖI VÌ VIẾT HÀM TỔNG HỢP TRONG WHERE ( WHERE CHẠY TRƯỚC HÀM TỔNG HỢP NÊN SẼ BÁO LỖI ).
