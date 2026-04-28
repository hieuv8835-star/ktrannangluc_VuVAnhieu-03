CREATE DATABASE AuctionDB;

USE AuctionDB;

CREATE TABLE Users (

user_id VARCHAR(5) PRIMARY KEY,

full_name VARCHAR(100) NOT NULL,

email VARCHAR(100) NOT NULL UNIQUE, phone VARCHAR(15) NOT NULL, account_type VARCHAR(50) NOT NULL, join_date DATE NOT NULL

);

CREATE TABLE Auction_Items (

item_id VARCHAR(5) PRIMARY KEY,

item_name VARCHAR(100) NOT NULL UNIQUE,

category VARCHAR(50) NOT NULL,

start_price DECIMAL(15,2) NOT NULL,

end_time DATETIME NOT NULL,

status VARCHAR(20) NOT NULL DEFAULT 'Active'

);

CREATE TABLE Bids (

bid_id INT AUTO_INCREMENT PRIMARY KEY,

item_id VARCHAR(5) NOT NULL,

user_id VARCHAR(5) NOT NULL,

bid_amount DECIMAL(15,2) NOT NULL CHECK (bid_amount > 0),

bid_time DATETIME NOT NULL,

CONSTRAINT fk_item FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id) ON DELETE CASCADE,

CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES Users(user_id),

CONSTRAINT unique_bid UNIQUE (item_id, user_id)

);
CREATE TABLE Winners (

winner_id INT AUTO_INCREMENT PRIMARY KEY,

item_id VARCHAR(5) NOT NULL UNIQUE,

user_id VARCHAR(5) NOT NULL,

final_price DECIMAL(15,2) NOT NULL,

win_date DATE NOT NULL,

FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),

FOREIGN KEY (user_id) REFERENCES Users(user_id)

);

ALTER TABLE Users ADD location VARCHAR(100);

INSERT INTO Users VALUES

('U01', 'Nguyen Anh Quan', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10', NULL),

('U02', 'Tran Minh Tu', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15', NULL),

('U03', 'Le Thu Thuy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20', NULL),

('U04', 'Pham Gia Bao', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12', NULL);

INSERT INTO Auction_Items VALUES
('101', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('102', 'Old Town Oil Painting', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
 ('103', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'), 
('104', '1990 Red Wine', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

INSERT INTO Bids (bid_id, item_id, user_id, bid_amount, bid_time) VALUES
(1, '101', 'U01', 55000000, '2025-11-10 09:00:00'),
(2, '102', 'U02', 16000000, '2025-11-10 10:30:00'),
(3, '101', 'U03', 60000000, '2025-11-11 14:00:00'),
(4, '103', 'U04', 36000000, '2025-11-12 08:00:00'),
(5, '102', 'U01', 17500000, '2025-11-12 15:20:00');
UPDATE Auction_Items
SET start_price = start_price * 1.15
WHERE item_id = '101';
UPDATE Users
SET account_type = 'VIP'
WHERE user_id = 'U02';
DELETE FROM Bids
WHERE bid_amount < 15000000;
SELECT * FROM Auction_Items WHERE category IN ('Tech', 'Jewelry');
SELECT full_name, email
FROM Users
WHERE full_name LIKE '%a%';
SELECT item_id, item_name, end_time
FROM Auction_Items
ORDER BY end_time ASC;
SELECT * FROM Auction_Items
ORDER BY start_price DESC
LIMIT 3;
SELECT item_name, category
FROM Auction_Items
LIMIT 2 OFFSET 1;
UPDATE Auction_Items
SET start_price = start_price * 0.9
WHERE HOUR(end_time) < 12;
UPDATE Users
SET full_name = LOWER(full_name);
DELETE FROM Auction_Items
WHERE status = 'Canceled';
SELECT b.bid_id, u.full_name, a.item_name, b.bid_amount
FROM Bids b
JOIN Users u ON b.user_id = u.user_id
JOIN Auction_Items a ON b.item_id = a.item_id
WHERE a.status = 'Active';
SELECT a.item_name, u.full_name
FROM Auction_Items a
LEFT JOIN Bids b ON a.item_id = b.item_id
LEFT JOIN Users u ON b.user_id = u.user_id;
SELECT item_id, SUM(bid_amount) AS total_bid
FROM Bids
GROUP BY item_id;
SELECT user_id, COUNT(DISTINCT item_id) AS total_items
FROM Bids
GROUP BY user_id
HAVING COUNT(DISTINCT item_id) >= 2;
SELECT *
FROM Bids
WHERE bid_amount < (SELECT AVG(bid_amount) FROM Bids);
SELECT DISTINCT u.full_name, u.account_type
FROM Users u
JOIN Bids b ON u.user_id = b.user_id
JOIN Auction_Items a ON b.item_id = a.item_id
WHERE a.item_name = 'Rolex Datejust 1970';
SELECT *
FROM Auction_Items
WHERE MONTH(end_time) = 11 AND YEAR(end_time) = 2025;
SELECT b.*
FROM Bids b
JOIN (
SELECT item_id, MAX(bid_amount) AS max_bid
FROM Bids
GROUP BY item_id
) 
ON b.item_id = t.item_id AND b.bid_amount = t.max_bid;