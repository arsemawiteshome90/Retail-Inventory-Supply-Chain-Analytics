# Retail Inventory & Supply Chain Analytics Portfolio

## Project Overview

This project analyzes retail inventory and sales data to identify sales trends, potential inventory shortages, demand forecasting issues, and operational performance differences across stores, product categories, and regions.

The analysis was completed using **Microsoft Excel, MySQL, and Power BI**.

## Project Objectives

- Analyze retail sales performance.
- Identify potential inventory shortages.
- Examine demand forecast data quality.
- Compare sales growth between 2022 and 2023.
- Develop interactive Power BI dashboards.
- Provide practical recommendations for inventory and supply chain management.

## Dataset Description

The dataset contains **73,100 records** covering January 2022 to January 2024.

It includes information about store locations, product categories, regions, inventory levels, units sold, units ordered, and demand forecasts.

The main year-over-year analysis compares 2022 and 2023. The January 2024 portion is incomplete.

## Tools Used

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, formulas, and preliminary analysis |
| MySQL | Data validation, SQL queries, and performance analysis |
| Power BI | Data visualization, DAX calculations, and dashboard development |

## Data Cleaning and Preparation

The data preparation process included:

- Checking for missing and duplicate records.
- Identifying negative demand forecasts.
- Reviewing zero-sales records.
- Validating inventory and sales values.
- Creating calculated fields in Excel.
- Importing and validating 73,100 records in MySQL.
- Preparing the cleaned dataset for Power BI.

## Key Findings

| Metric | Result |
|---|---|
| Total records | 73,100 |
| Total units sold | 9,975,582 |
| Inventory below nonnegative demand forecast | 2,585 (3.54%) |
| Negative demand forecast records | 673 (0.92%) |
| Highest-selling store | S003 |
| Highest-selling product category | Furniture |
| Overall 2022–2023 units-sold change | −0.42% |

### Sales Performance

Store S003 recorded the highest total units sold.

Furniture recorded the highest total sales volume among product categories.

Between 2022 and 2023, the South region experienced the highest percentage growth (+0.97%), while the West region recorded the largest decline (−2.01%).

### Inventory Analysis

Approximately 3.54% of records had inventory levels below their nonnegative demand forecasts.

These records indicate potential inventory shortage risks, but they do not prove actual stockouts.

### Data Quality

The analysis identified 673 records containing negative demand forecasts. These values require investigation because they may affect the reliability of demand planning and inventory analysis.

## Power BI Dashboard

The Power BI report contains four pages:

1. **Sales Overview:** Sales KPIs, store performance, category sales, and monthly sales trends.
2. **Inventory Analysis:** Potential inventory shortages by store, category, and region.
3. **Data Quality:** Negative demand forecast records and category comparisons.
4. **Sales Growth:** Year-over-year sales changes by store, category, and region.

## Business Recommendations

1. Investigate inventory records where stock is below forecast demand.
2. Review negative demand forecasts and improve data validation.
3. Examine sales declines in underperforming regions and categories.
4. Monitor inventory and sales indicators regularly using dashboards.
5. Improve forecasting and replenishment decisions using validated demand information.

## Project Limitations

- The dataset includes an incomplete January 2024 period.
- Inventory-below-forecast records do not necessarily represent stockouts.
- Negative forecasts require business validation before correction.
- The forecast horizon is not confirmed, limiting interpretation of forecast accuracy.
- Units sold represent sales volume, not monetary revenue.

## Conclusion

This project demonstrates a practical end-to-end data analytics workflow, from Excel data preparation through SQL analysis to Power BI visualization.

It highlights how data analytics can support better inventory management, demand planning, and supply chain decision-making.