CREATE DATABASE hotel_vip_campaign;
USE hotel_vip_campaign;

DROP TABLE Users;
DROP TABLE Hotels;
DROP TABLE Bookings;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100) NOT NULL,
    star_rating INT NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    hotel_id INT NOT NULL,
    total_price DECIMAL(12,2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users (user_id, full_name) VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C'),
(4, 'Pham Van D'),
(5, 'Hoang Thi E');

INSERT INTO Hotels (hotel_id, hotel_name, star_rating) VALUES
(101, 'Luxury Saigon Hotel', 5),
(102, 'Grand Palace Hotel', 5),
(103, 'Sunshine Hotel', 4),
(104, 'Blue Ocean Hotel', 3);

INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
(1, 101, 12000000, 'COMPLETED'),
(1, 101, 15000000, 'COMPLETED'),
(1, 102, 28000000, 'COMPLETED'),
(1, 103, 10000000, 'COMPLETED'),

(2, 101, 22000000, 'COMPLETED'),
(2, 101, 18000000, 'COMPLETED'),
(2, 102, 17000000, 'COMPLETED'),

(3, 103, 25000000, 'COMPLETED'),
(3, 103, 27000000, 'COMPLETED'),
(3, 104, 5000000, 'COMPLETED'),

(4, 104, 2000000, 'COMPLETED'),
(4, 101, -2000000, 'COMPLETED'),

(5, 102, 35000000, 'PENDING'),
(5, 102, 30000000, 'COMPLETED');

SELECT
    u.full_name AS customer_name,
    h.star_rating,
    SUM(b.total_price) AS total_spending
FROM Bookings b
INNER JOIN Users u
    ON b.user_id = u.user_id
INNER JOIN Hotels h
    ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
AND b.total_price > 0
GROUP BY
    u.user_id,
    u.full_name,
    h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY
    h.star_rating DESC,
    total_spending DESC;