
SELECT
    `Date`,
    `Store ID`,
    `Product ID`,
    `Units Sold`,
    `Demand Forecast`,
    ROUND(ABS(`Demand Forecast` - `Units Sold`), 2) AS Absolute_Error
FROM retail_inventory.retail_inventory_cleaned
WHERE `Demand Forecast` >= 0
ORDER BY Absolute_Error DESC
LIMIT 10;





SELECT
    LEFT(`Date`, 4) AS Year,
    ROUND(AVG(`Demand Forecast` - `Units Sold`), 2) AS Average_Forecast_Bias
FROM retail_inventory.retail_inventory_cleaned
WHERE `Demand Forecast` >= 0
GROUP BY LEFT(`Date`, 4)
ORDER BY Year;


SELECT
    LEFT(`Date`, 7) AS Sales_Month,
    SUM(`Units Sold`) AS Total_Units_Sold
FROM retail_inventory.retail_inventory_cleaned
GROUP BY LEFT(`Date`, 7)
ORDER BY Total_Units_Sold DESC
LIMIT 5;








SELECT
    `Store ID`,
    SUM(CASE WHEN LEFT(`Date`, 4) = '2022' THEN `Units Sold` ELSE 0 END) AS Sales_2022,
    SUM(CASE WHEN LEFT(`Date`, 4) = '2023' THEN `Units Sold` ELSE 0 END) AS Sales_2023,
    ROUND(
        100.0 * (
            SUM(CASE WHEN LEFT(`Date`, 4) = '2023' THEN `Units Sold` ELSE 0 END)
            - SUM(CASE WHEN LEFT(`Date`, 4) = '2022' THEN `Units Sold` ELSE 0 END)
        ) / NULLIF(SUM(CASE WHEN LEFT(`Date`, 4) = '2022' THEN `Units Sold` ELSE 0 END), 0),
        2
    ) AS Growth_Percentage
FROM retail_inventory.retail_inventory_cleaned
WHERE LEFT(`Date`, 4) IN ('2022', '2023')
GROUP BY `Store ID`
ORDER BY Growth_Percentage DESC;




