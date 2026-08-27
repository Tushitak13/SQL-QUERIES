CREATE DATABASE CustomerPurchasehistory;
USE CustomerPurchasehistory;
CREATE TABLE customer(
	Customer int UNIQUE,
    Age INT,
    Gender Varchar(50),
    ItemPurchase Varchar(100),
    Category Varchar(50),
    Purchase INT,
    Location Varchar(100),
    Size VARCHAR(10),
    Color Varchar(50),
    Season Varchar(50),
    ReviewRating decimal(3,1),
    Subscription Varchar(10),
    Payment Varchar(50),
    Shipping Varchar(50),
    DiscountApplied Varchar(50),
    PromoCode Varchar(50),
    PreviousPurchases INT,
    PreferredPaymentMethod Varchar(50),
    FrequencyofPurchases Varchar(50)
);
START TRANSACTION;

UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 1;
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';
LOAD DATA LOCAL INFILE 'C:/Users/kohli/Downloads/shopping_trends.csv'
INTO TABLE customer
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/shopping_trends.csv'
INTO TABLE customer
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
TRUNCATE TABLE customer;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/shopping_trends.csv'
INTO TABLE customer
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT * FROM customer;
START TRANSACTION;
UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 1;
SELECT * FROM customer;

INSERT INTO customer
(Customer, Age, Gender, ItemPurchase, Category, Purchase, Location,
Size, Color, Season, ReviewRating, Subscription, Payment, Shipping,
DiscountApplied, PromoCode, PreviousPurchases,
PreferredPaymentMethod, FrequencyofPurchases)
VALUES
(3901, 25, 'Female', 'Handbag', 'Accessories', 75, 'California',
'M', 'Black', 'Summer', 4.5, 'Yes', 'Credit Card', 'Express',
'No', 'No', 5, 'Credit Card', 'Weekly');
COMMIT;
SELECT * FROM customer;

SELECT *
FROM customer
WHERE Customer = 3901;


START TRANSACTION;

UPDATE customer
SET Purchase = Purchase + 100
WHERE Customer = 2;
ROLLBACK;


UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 3;

SAVEPOINT purchase_updated;

UPDATE customer
SET ReviewRating = 5.0
WHERE Customer = 3;
ROLLBACK TO SAVEPOINT purchase_updated;
COMMIT;




START TRANSACTION;
UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 3;
SAVEPOINT purchase_updated;
UPDATE customer
SET ReviewRating = 5.0
WHERE Customer = 3;
ROLLBACK TO SAVEPOINT purchase_updated;
COMMIT;
SELECT Customer, PreviousPurchases, ReviewRating
FROM customer
WHERE Customer = 3;

START TRANSACTION;
UPDATE customer
SET PreviousPurchases = PreviousPurchases + 5
WHERE Customer = 4;
SAVEPOINT points_added;
DELETE FROM customer
WHERE Customer = 3901;
ROLLBACK TO SAVEPOINT points_added;
COMMIT;
SELECT Customer, PreviousPurchases
FROM customer
WHERE Customer = 4;


START TRANSACTION;
UPDATE customer
SET Purchase = Purchase * 0.90
WHERE Category = 'Clothing';
SAVEPOINT discount_applied;
RELEASE SAVEPOINT discount_applied;
COMMIT;


SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT *
FROM customer
WHERE Customer = 10;
COMMIT;

START TRANSACTION;
UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 10;
UPDATE customer
SET Subscription = 'Yes'
WHERE Customer = 10;
UPDATE customer
SET PreferredPaymentMethod = 'Credit Card'
WHERE Customer = 10;
COMMIT;
SELECT Customer, PreviousPurchases, Subscription, PreferredPaymentMethod
FROM customer
WHERE Customer = 10;

START TRANSACTION;
UPDATE customer
SET Purchase = Purchase - 20
WHERE Customer = 20;
UPDATE customer
SET DiscountApplied = 'Yes'
WHERE Customer = 20;
SAVEPOINT refund_point;
UPDATE customer
SET PromoCode = 'Yes'
WHERE Customer = 20;
ROLLBACK TO SAVEPOINT refund_point;
COMMIT;


START TRANSACTION;
SAVEPOINT before_price_update;
UPDATE customer
SET Purchase = Purchase * 1.10
WHERE Category = 'Clothing';
ROLLBACK TO SAVEPOINT before_price_update;
COMMIT;


START TRANSACTION;
UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 30;
SAVEPOINT customer1_updated;
UPDATE customer
SET PreviousPurchases = PreviousPurchases + 1
WHERE Customer = 31;
ROLLBACK TO SAVEPOINT customer1_updated;
COMMIT;


USE CustomerPurchasehistory;
START TRANSACTION;
INSERT INTO shopping_trends
(`Customer ID`, Age, Gender, `Item Purchased`, Category,
 `Purchase Amount (USD)`, Location, Size, Color, Season,
 `Review Rating`, `Subscription Status`, `Payment Method`,
 `Shipping Type`, `Discount Applied`, `Promo Code Used`,
 `Previous Purchases`, `Preferred Payment Method`,
 `Frequency of Purchases`)
VALUES
(5001, 25, 'Male', 'Shirt', 'Clothing',
 50, 'California', 'M', 'Blue', 'Summer',
 4.5, 'Yes', 'Credit Card', 'Express',
 'No', 'No', 5, 'Credit Card', 'Monthly');
INSERT INTO shopping_trends
(`Customer ID`, Age, Gender, `Item Purchased`, Category,
 `Purchase Amount (USD)`, Location, Size, Color, Season,
 `Review Rating`, `Subscription Status`, `Payment Method`,
 `Shipping Type`, `Discount Applied`, `Promo Code Used`,
 `Previous Purchases`, `Preferred Payment Method`,
 `Frequency of Purchases`)
VALUES
(5001, 25, 'Male', 'Jeans', 'Clothing',
 70, 'California', 'M', 'Black', 'Summer',
 4.2, 'Yes', 'Credit Card', 'Express',
 'No', 'No', 6, 'Credit Card', 'Monthly');
COMMIT;

SELECT `Customer ID`, `Item Purchased`, `Purchase Amount (USD)`
FROM shopping_trends
WHERE `Customer ID` = 1;



UPDATE shopping_trends
SET `Purchase Amount (USD)` = `Purchase Amount (USD)` + 100
WHERE `Customer ID` = 1;
ROLLBACK;
SELECT `Customer ID`, `Item Purchased`, `Purchase Amount (USD)`
FROM shopping_trends
WHERE `Customer ID` = 1;

START TRANSACTION;

DELETE FROM shopping_trends
WHERE `Customer ID` = 2
AND `Item Purchased` = 'Shirt';
COMMIT;
SELECT *
FROM shopping_trends
WHERE `Customer ID` = 2
AND `Item Purchased` = 'Shirt';


INSERT INTO shopping_trends
(`Customer ID`, Age, Gender, `Item Purchased`, Category,
 `Purchase Amount (USD)`, Location, Size, Color, Season,
 `Review Rating`, `Subscription Status`, `Payment Method`,
 `Shipping Type`, `Discount Applied`, `Promo Code Used`,
 `Previous Purchases`, `Preferred Payment Method`,
 `Frequency of Purchases`)
VALUES
(5002, 30, 'Female', 'Dress', 'Clothing',
 80, 'Texas', 'L', 'Red', 'Summer',
 4.5, 'Yes', 'Credit Card', 'Express',
 'No', 'No', 4, 'Credit Card', 'Weekly');
ROLLBACK;

SELECT *
FROM shopping_trends
WHERE `Customer ID` = 5002;


INSERT INTO shopping_trends
(`Customer ID`, Age, Gender, `Item Purchased`, Category,
 `Purchase Amount (USD)`, Location, Size, Color, Season,
 `Review Rating`, `Subscription Status`, `Payment Method`,
 `Shipping Type`, `Discount Applied`, `Promo Code Used`,
 `Previous Purchases`, `Preferred Payment Method`,
 `Frequency of Purchases`)
VALUES
(5003, 28, 'Male', 'Jacket', 'Clothing',
 100, 'New York', 'M', 'Black', 'Winter',
 4.0, 'No', 'Cash', 'Free Shipping',
 'Yes', 'Yes', 3, 'Cash', 'Monthly');
SAVEPOINT after_order;
UPDATE shopping_trends
SET `Payment Method` = 'Debit Card'
WHERE `Customer ID` = 5003;
ROLLBACK TO after_order;
SELECT *
FROM shopping_trends
WHERE `Customer ID` = 5003;
COMMIT;