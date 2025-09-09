USE real_estate;

-- Preview first 10 rows
SELECT * 
FROM aus_real_estate 
LIMIT 10;

-- Check number of records
SELECT COUNT(*) 
FROM aus_real_estate;

-- Average house price by state
SELECT State, ROUND(AVG(Price),2) AS AvgPrice
FROM aus_real_estate
GROUP BY State
ORDER BY AvgPrice DESC;

-- Top 10 most expensive properties
SELECT *
FROM aus_real_estate
ORDER BY Price DESC
LIMIT 10;

-- Bedrooms vs Average Price
SELECT Bedrooms, ROUND(AVG(Price),2) AS AvgPrice
FROM aus_real_estate
GROUP BY Bedrooms
ORDER BY Bedrooms;

-- Garage impact on price
SELECT CASE WHEN Garage > 0 THEN 'With Garage' ELSE 'No Garage' END AS Garage_Status,
       ROUND(AVG(Price),2) AS AvgPrice
FROM aus_real_estate
GROUP BY Garage_Status;

-- Price per square foot by city
SELECT City, ROUND(AVG(Price/SqFt),2) AS PricePerSqFt
FROM aus_real_estate
GROUP BY City
ORDER BY PricePerSqFt DESC;

-- Price vs Lot_Area
SELECT ROUND(AVG(Lot_Area),0) AS AvgLotSize, ROUND(AVG(Price),0) AS AvgPrice
FROM aus_real_estate;

-- Average property age by state
SELECT State, ROUND(AVG(YEAR(CURDATE()) - Year_Built),1) AS AvgAge
FROM aus_real_estate
GROUP BY State
ORDER BY AvgAge;

-- Find properties above 95th percentile of price
WITH price_percentiles AS (
    SELECT Price,
           NTILE(100) OVER (ORDER BY Price) AS percentile_rank
    FROM aus_real_estate
)
SELECT *
FROM price_percentiles
WHERE percentile_rank >= 95;










