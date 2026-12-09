-- Homework Q1
SELECT *
FROM sales
WHERE amount > 2000 AND Boxes < 100;

-- Homework Q2
SELECT s.saleDate, s.amount, p.Salesperson, s.SPID, p.SPID
FROM sales s
JOIN people p ON p.SPID = s.SPID
WHERE s.SaleDate >= '2022-01-01' AND s.SaleDate < '2022-02-01'
;


