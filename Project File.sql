show tables

DESC sales

SELECT * FROM sales;

SELECT SaleDate, Amount, Customers FROM sales;

SELECT SaleDate, Amount, Boxes, Amount/ Boxes FROM sales;
-- Same thing just gave a named AMount/Boxes
SELECT SaleDate, Amount, Boxes, Amount/ Boxes 'Amount per Box' FROM sales;

SELECT * FROM sales
WHERE amount > 10000


