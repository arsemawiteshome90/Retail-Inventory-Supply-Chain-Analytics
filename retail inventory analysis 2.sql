
SELECT
    LEFT(`Date`, 7) AS Sales_Month,
    COUNT(DISTINCT `Date`) AS Days_Recorded,
    DAY(LAST_DAY(STR_TO_DATE(
        CONCAT(LEFT(MIN(`Date`), 7), '-01'),
        '%Y-%m-%d'
    ))) AS Days_In_Month
FROM retail_inventory.retail_inventory_cleaned
GROUP BY LEFT(`Date`, 7)
ORDER BY Sales_Month;





SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN `Store ID` IS NULL THEN 1 ELSE 0 END) AS Missing_Store,
    SUM(CASE WHEN `Product ID` IS NULL THEN 1 ELSE 0 END) AS Missing_Product,
    SUM(CASE WHEN `Category` IS NULL THEN 1 ELSE 0 END) AS Missing_Category,
    SUM(CASE WHEN `Region` IS NULL THEN 1 ELSE 0 END) AS Missing_Region,
    SUM(CASE WHEN `Units Ordered` IS NULL THEN 1 ELSE 0 END) AS Missing_Orders
FROM retail_inventory.retail_inventory_cleaned;
