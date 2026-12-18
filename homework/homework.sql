-- Homework Q1
SELECT *
FROM sales
WHERE amount > 2000 AND Boxes < 100;

-- Homework Q2
SELECT s.saleDate, s.amount, p.Salesperson, s.SPID, p.SPID
FROM sales s
JOIN people p ON p.SPID = s.SPID
WHERE s.SaleDate >= '2022-01-01' AND s.SaleDate < '2022-02-01';

-- Homework Q3
SELECT pr.product, sum(s.boxes) 
FROM sales s
JOIN products pr ON s.pid = pr.pid
WHERE pr.product IN ('Milk Bars', 'Eclairs')
GROUP BY pr.Product 
;

-- Homework Q4
SELECT pr.product, sum(s.Boxes) as 'Total Boxes'
FROM sales s
JOIN products pr ON s.pid = pr.pid
WHERE pr.product IN ('Milk Bars', 'Eclairs')
AND SaleDate BETWEEN '2022-02-01' AND '2022-02-07'
GROUP BY pr.Product;

-- Homework 5
SELECT s.customers, s.boxes, s.saledate
FROM sales s
WHERE s.Customers < 100 AND  s.boxes < 100 AND weekday(SaleDate) =2; 


-- Homework Q1H
SELECT DISTINCT p.Salesperson
FROM sales s
JOIN people p ON p.SPID = s.SPID
WHERE s.saledate BETWEEN '2022-01-01' AND '2022-01-07';

-- Homework Q2H
SELECT p.Salesperson
FROM people p
WHERE p.Salesperson NOT IN (SELECT DISTINCT p.Salesperson
FROM sales s
JOIN people p ON p.SPID = s.SPID
WHERE s.saledate BETWEEN '2022-01-01' AND '2022-01-07'
);

-- Homework Q3H
SELECT YEAR(SaleDate), MONTH(Saledate), COUNT(*)
FROM sales
WHERE boxes > 1000
GROUP BY MONTH(Saledate),YEAR(SaleDate);

-- Homework Q4H
SELECT YEAR(SaleDate), MONTH(Saledate), COUNT(*)
FROM sales s
JOIN geo g ON s.geoid = g.geoid
JOIN products p ON p.pid = s.pid
WHERE s.boxes >= 1 AND g.geo = 'New Zealand' AND p.product = 'After Nines'
GROUP BY MONTH(Saledate),YEAR(SaleDate);


-- Homework Q5H
SELECT g.geo, sum(s.boxes)
FROM sales s
JOIN geo g ON s.geoid = g.geoid
WHERE g.geo = 'India' OR g.geo ='Australia' 
GROUP BY g.geo
-- ORDER BY  MONTH(Saledate), YEAR(SaleDate);










