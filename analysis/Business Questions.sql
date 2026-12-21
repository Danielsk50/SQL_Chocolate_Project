-- Business Questions
-- "How many shipments over 500 boxes went to India each month
-- Remeber Count * counts the rows

SELECT g.geo, MONTH(s.SaleDate), SUM(s.boxes), COUNT(*) 
FROM sales s
JOIN geo g ON g.GeoID = s.GeoID
WHERE boxes > 500 AND geo = 'India' 
GROUP BY g.Geo, MONTH(s.saledate)
;

