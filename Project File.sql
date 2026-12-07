show tables

DESC sales

SELECT * FROM sales;

SELECT SaleDate, Amount, Customers FROM sales;

SELECT SaleDate, Amount, Boxes, Amount/ Boxes FROM sales;
-- Same thing just gave a named AMount/Boxes
SELECT SaleDate, Amount, Boxes, Amount/ Boxes 'Amount per Box' FROM sales;

SELECT * FROM sales
WHERE amount > 10000;

SELECT * FROM Sales
WHERE Amount > 1000 AND SaleDate >= '2022-01-01';

SELECT SaleDate, Amount FROM SALES
WHERE amount > 1000 AND YEAR(SaleDate) = 2022
ORDER BY amount desc;

SELECT * FROM sales
WHERE boxes > 0 AND boxes <=50;
-- This is shorteer and looks better
SELECT * FROM sales
WHERE boxes BETWEEN 0 AND 50;

-- Checking the sales date for Friday 4
SELECT SaleDate, Amount, Boxes, Weekday(SaleDate) AS 'Day of Week'
FROM Sales
WHERE weekday(SaleDate) = 4;

SELECT * FROM people
WHERE team IN ('Delish', 'Jucies');