use azure_practice;

CREATE TABLE sch_data (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    unit_price DECIMAL(10,2),
    launch_date DATE,
    quantity INT
);

INSERT INTO sch_data
(product_id, product_name, category, brand, unit_price, launch_date, quantity)
VALUES
(101, 'Laptop', 'Electronics', 'Dell', 75000.00, '2023-01-15', 20),
(102, 'Mouse', 'Electronics', 'Logitech', 500.00, '2023-03-10', 100),
(103, 'Keyboard', 'Electronics', 'Logitech', 1500.00, '2023-02-20', 80),
(104, 'Monitor', 'Electronics', 'Dell', 12000.00, '2023-04-05', 30),
(105, 'Headphones', 'Electronics', 'Sony', 2500.00, '2023-05-12', 60),
(106, 'Tablet', 'Electronics', 'Samsung', 25000.00, '2023-06-18', 25),
(107, 'Smartphone', 'Electronics', 'Samsung', 25000.00, '2023-07-22', 40),
(108, 'Webcam', 'Electronics', 'Logitech', 1500.00, '2023-08-14', 50),

(109, 'T-Shirt', 'Clothing', 'Nike', 800.00, '2023-01-10', 200),
(110, 'Jeans', 'Clothing', 'Levis', 2000.00, '2023-02-15', 100),
(111, 'Jacket', 'Clothing', 'Nike', 3500.00, '2023-03-20', 50),
(112, 'Shirt', 'Clothing', 'Adidas', 1200.00, '2023-04-25', 150),
(113, 'Shorts', 'Clothing', 'Nike', 800.00, '2023-05-30', 120),
(114, 'Sweater', 'Clothing', 'Adidas', 2000.00, '2023-06-05', 70),
(115, 'Sneakers', 'Clothing', 'Nike', 3500.00, '2023-07-12', 90),
(116, 'Cap', 'Clothing', 'Adidas', 500.00, '2023-08-20', 180),

(117, 'Desk', 'Furniture', 'IKEA', 8000.00, '2023-01-05', 15),
(118, 'Chair', 'Furniture', 'IKEA', 3000.00, '2023-02-10', 40),
(119, 'Bookshelf', 'Furniture', 'Godrej', 8000.00, '2023-03-15', 20),
(120, 'Table', 'Furniture', 'Godrej', 5000.00, '2023-04-20', 25),
(121, 'Sofa', 'Furniture', 'IKEA', 25000.00, '2023-05-25', 10),
(122, 'Cabinet', 'Furniture', 'Godrej', 5000.00, '2023-06-30', 30),
(123, 'Stool', 'Furniture', 'IKEA', 1500.00, '2023-07-05', 60),
(124, 'Bed', 'Furniture', 'Godrej', 25000.00, '2023-08-10', 12),

(125, 'Mixer', 'Appliances', 'Philips', 2500.00, '2023-01-12', 35),
(126, 'Toaster', 'Appliances', 'Philips', 1500.00, '2023-02-17', 45),
(127, 'Microwave', 'Appliances', 'LG', 12000.00, '2023-03-22', 20),
(128, 'Refrigerator', 'Appliances', 'LG', 25000.00, '2023-04-27', 15),
(129, 'Washing Machine', 'Appliances', 'Samsung', 25000.00, '2023-05-02', 18),
(130, 'Electric Kettle', 'Appliances', 'Philips', 1500.00, '2023-06-07', 55),

(131, 'Mouse', 'Electronics', 'Logitech', 500.00, '2023-03-10', 100);


SELECT * FROM sch_data;


SELECT *,
ROW_NUMBER () OVER ( ORDER BY unit_price ASC) AS NEW_PR
FROM sch_data;


SELECT * ,
ROW_NUMBER () OVER ( PARTITION BY category ORDER BY unit_price  ASC) AS new_pr
FROM sch_data;

SELECT * ,
ROW_NUMBER () OVER ( PARTITION BY category,brand ORDER BY unit_price  ASC) AS new_pr
FROM sch_data;


SELECT *,
RANK () OVER (ORDER BY unit_price DESC) AS new_rk
FROM sch_data;


SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY unit_price DESC) AS new_rk
FROM sch_data;


SELECT * ,
ROW_NUMBER () OVER (PARTITION BY brand ORDER BY launch_date ASC) AS new_pr
FROM sch_data;


SELECT * FROM
(
SELECT * ,
ROW_NUMBER () OVER ( PARTITION BY category ORDER BY unit_price ASC) AS chp_pr
FROM sch_data ) temp_tab
WHERE chp_pr = 1;



SELECT * FROM
(
SELECT * ,
ROW_NUMBER () OVER (PARTITION BY category ORDER BY unit_price DESC) AS exp_pr
FROM sch_data ) temp_tab
WHERE exp_pr = 1;

SELECT * FROM
(
SELECT * ,
DENSE_RANK () OVER (ORDER BY unit_price DESC) AS EXP_PR
FROM sch_data ) temp_data
WHERE EXP_PR <= 3 ;

SELECT * FROM 
(
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY unit_price DESC) AS exp_pr
FROM sch_data ) AS temp_data
WHERE exp_pr <= 3 ;



-------


SELECT * FROM
(
SELECT *,
DENSE_RANK() OVER ( PARTITION BY category ORDER BY unit_price DESC) AS exp_pr
FROM sch_data ) AS temp_tab
WHERE exp_pr = 2;

SELECT * FROM
(
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY brand ORDER BY unit_price ASC) AS chp_pr
FROM sch_data ) temp_dat
WHERE chp_pr = 2;

SELECT * FROM
(
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY unit_price DESC) AS hig_pr
FROM sch_data ) temp_data
WHERE hig_pr = 1;


SELECT * FROM 
 (
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY unit_price DESC) hig_pr
FROM sch_data ) temp_data
WHERE hig_pr = 2;

SELECT * FROM 
 (
SELECT * ,
DENSE_RANK () OVER (PARTITION BY category ORDER BY quantity DESC) AS ca_pr
FROm sch_data ) temp_data
WHERE ca_pr <= 3;


SELECT * FROM 
(
SELECT * ,
ROW_NUMBER () OVER (  PARTITION BY product_name, category ORDER BY product_id ASC) AS pr_data
FROm sch_data ) temp_data
WHERE pr_data = 1;


SELECT * FROM
(
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY launch_date DESC ) AS lat_lau
FROM sch_data ) temp_data
WHERE lat_lau = 1;

SELECT * FROM 
(
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY unit_price DESC ) AS top_pr
FROM sch_data ) temp_data
WHERE top_pr <= 3;

SELECT * FROM 
(
SELECT * ,
DENSE_RANK () OVER ( ORDER BY unit_price DESC ) AS thr_pr
FROM sch_data ) temp_tab
WHERE thr_pr = 3;


SELECT * FROM  
(
SELECT * ,
DENSE_RANK () OVER ( PARTITION BY category ORDER BY unit_price DESC ) AS hih_pr
FROM sch_data ) temp_data
WHERE hih_pr > 2



