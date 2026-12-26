-- Business Questions
-- "How many shipments over 500 boxes went to India each month
-- Remember Count * counts the rows W

SELECT g.geo, MONTH(s.SaleDate), YEAR(s.saledate), SUM(s.boxes), COUNT(*) AS 'Number of Rows'
FROM sales s
JOIN geo g ON g.GeoID = s.GeoID
WHERE boxes > 500 AND geo = 'India' 
GROUP BY g.Geo, MONTH(s.saledate), YEAR(s.saledate)
;

-- How many shipments under 100 boxes went to the USA each month?

SELECT g.geo,SUM(s.boxes), COUNT(*) AS 'Number of Shipments', MONTH(SaleDate), YEAR(SaleDate)
FROM sales s 
JOIN geo g ON g.GeoID = s.GeoID
WHERE s.boxes < 100 AND g.geo ='USA'
GROUP BY g.geo, MONTH (SaleDate), YEAR(SaleDate)
;

