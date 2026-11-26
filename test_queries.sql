-- a) Find addresses of homes for sale in the city "Bethlehem" costing between $200,000 and $250,000.
SELECT p.street_address 
FROM Property p
JOIN Listing l ON p.property_id = l.property_id
WHERE p.city = 'Bethlehem' 
  AND l.list_price BETWEEN 200000 AND 250000 
  AND l.status = 'Available';

-- b) Find addresses of homes for sale in the school district "Parkland" with 4 or more bedrooms and no swimming pool.
SELECT p.street_address 
FROM Property p
JOIN Listing l ON p.property_id = l.property_id
JOIN School_District sd ON p.district_id = sd.district_id
WHERE sd.name = 'Parkland' 
  AND p.bedrooms >= 4 
  AND p.has_pool = FALSE 
  AND l.status = 'Available';

-- c) Find the name of the agent who has sold the most property in the year 2004 by total dollar value.
SELECT a.name
FROM Agent a
JOIN Sale s ON a.agent_id = s.selling_agent_id
WHERE YEAR(s.sale_date) = 2004
GROUP BY a.agent_id, a.name
ORDER BY SUM(s.sale_price) DESC
LIMIT 1;

-- d) For each agent, compute the average selling price of properties sold in 2004,
-- and the average time the property was on the market.
SELECT a.name, 
       AVG(s.sale_price) AS AvgSellingPrice, 
       AVG(DATEDIFF(s.sale_date, l.list_date)) AS AvgDaysOnMarket
FROM Agent a
JOIN Sale s ON a.agent_id = s.selling_agent_id
JOIN Listing l ON s.listing_id = l.listing_id
WHERE YEAR(s.sale_date) = 2004
GROUP BY a.agent_id, a.name;

-- e) Show a picture of the most expensive house(s) in the database.
SELECT p.image 
FROM Property p
JOIN Listing l ON p.property_id = l.property_id
WHERE l.list_price = (SELECT MAX(list_price) FROM Listing);

-- f) Record the sale of a property that had been listed as being available.
START TRANSACTION;
INSERT INTO Sale (sale_price, sale_date, listing_id, buyer_id, selling_agent_id, buyer_agent_id) 
VALUES (340000.00, CURRENT_DATE, 3, 2, 3, 1);

UPDATE Listing 
SET status = 'Sold' 
WHERE listing_id = 3;
COMMIT;

-- g) Add a new agent to the database.
INSERT INTO Agent (name, phone, email, license_no, hire_date) 
VALUES ('Diana Debut', '555-1004', 'diana@office.com', 'LIC104', CURRENT_DATE);