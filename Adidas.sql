/*==========================================================
    PROJECT : Adidas US Sales Analytics
    DATABASE: PostgreSQL
    TABLE   : adidas_sales
==========================================================*/


/*==========================================================
1. DATA VALIDATION
==========================================================*/

-- View first 5 records
SELECT *
FROM adidas_sales
LIMIT 5;

-- Check table schema
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'adidas_sales'
ORDER BY ordinal_position;


/*==========================================================
2. EXECUTIVE KPIs
==========================================================*/

-- Total Revenue
SELECT
    SUM("Total Sales") AS total_revenue
FROM adidas_sales;

-- Total Operating Profit
SELECT
    SUM("Operating Profit") AS total_profit
FROM adidas_sales;

-- Total Units Sold
SELECT
    SUM("Units Sold") AS total_units_sold
FROM adidas_sales;

-- Average Revenue per Transaction
SELECT
    AVG("Total Sales") AS average_sales
FROM adidas_sales;

-- Average Operating Profit
SELECT
    AVG("Operating Profit") AS average_profit
FROM adidas_sales;


/*==========================================================
3. REGIONAL ANALYSIS
==========================================================*/

-- Revenue by Region
SELECT
    "Region",
    SUM("Total Sales") AS revenue
FROM adidas_sales
GROUP BY "Region"
ORDER BY revenue DESC;

-- Profit by Region
SELECT
    "Region",
    SUM("Operating Profit") AS profit
FROM adidas_sales
GROUP BY "Region"
ORDER BY profit DESC;


/*==========================================================
4. RETAILER ANALYSIS
==========================================================*/

-- Revenue by Retailer
SELECT
    "Retailer",
    SUM("Total Sales") AS revenue
FROM adidas_sales
GROUP BY "Retailer"
ORDER BY revenue DESC;


/*==========================================================
5. PRODUCT ANALYSIS
==========================================================*/

-- Revenue by Product
SELECT
    "Product",
    SUM("Total Sales") AS revenue
FROM adidas_sales
GROUP BY "Product"
ORDER BY revenue DESC;


/*==========================================================
6. SALES CHANNEL ANALYSIS
==========================================================*/

-- Revenue by Sales Method
SELECT
    "Sales Method",
    SUM("Total Sales") AS revenue
FROM adidas_sales
GROUP BY "Sales Method"
ORDER BY revenue DESC;


/*==========================================================
7. TIME SERIES ANALYSIS
==========================================================*/

-- Monthly Revenue
SELECT
    "Month",
    SUM("Total Sales") AS revenue
FROM adidas_sales
GROUP BY "Month"
ORDER BY revenue DESC;

SELECT "Retailer",
		SUM("Total Sales") AS revenue,
		ROW_NUMBER() OVER(
			Order by SUM("Total Sales") DESC
		) AS row_num
FROM adidas_sales
GROUP BY "Retailer"


SELECT "Retailer",
		SUM("Total Sales") AS revenue,
		RANK() OVER(
			Order by SUM("Total Sales") DESC
		) AS row_num
FROM adidas_sales
GROUP BY "Retailer"




