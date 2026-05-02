-- QUESTIONS: 
-- Which products and regions yield the highest return?
-- Which sales method is the most effective?
-- Which retailers contribute to Adidas' profit more effectively and where is there room for improvement?

--- Q1 ---

-- #1 (highest return products in terms of profit)
SELECT 
    Product, 
    SUM(operating_profit) AS total_profit, 
    SUM(operating_profit) * 1.0 / SUM(total_sales) AS profit_margin
FROM dbo.adidas_sales
WHERE YEAR(invoice_date) = 2021
GROUP BY Product
ORDER BY total_profit DESC;

-- Notes: both in terms of total revenue and earned profits,
-- Men's Street Footwear are the most profitable products (in total profit, and margin of 39%).
-- Women's athletic footwear is the least.
-- It may be an under-utilized product considerings its above-average profit margin (~36%)


-- #2.1 (highest yield state in terms of profit)
SELECT 
    State, 
    Region, 
    SUM(operating_profit) AS state_profit
FROM dbo.adidas_sales
WHERE YEAR(invoice_date) = 2021
GROUP BY State, Region
ORDER BY state_profit DESC;

-- #2.2 (highest Profit Margin by state)
SELECT 
    State, 
    Region, 
    SUM(operating_profit) * 1.0 / SUM(total_sales) as state_margin
FROM dbo.adidas_sales
WHERE YEAR(invoice_date) = 2021
GROUP BY State, Region
ORDER BY state_margin DESC;


--#2.3 (highest by region)
SELECT 
    Region, 
    SUM(total_sales) AS total_revenue, 
    SUM(operating_profit) AS total_profit, 
    SUM(operating_profit) * 1.0 / SUM(total_sales) AS profit_margin
FROM dbo.adidas_sales
WHERE YEAR(invoice_date) = 2021
GROUP BY Region
ORDER BY total_profit DESC;

-- NOTES:
-- California is the most profitable/has highest revenue by State but 5th lowest profit margin (32%)
-- Alabama shows the highest profit margin (~51%), though this may be influenced by lower overall sales volume
-- west is most profitable region with lowest sales efficiency (profit margin)
-- South is the middle-most profitable with the highest profit-margin, making it a region that could be capitalized upon



--- Q2 ---

-- #1 most effective sales method
SELECT 
    sales_method, 
    SUM(total_sales) AS total_revenue, 
    SUM(operating_profit) AS total_profit, 
    SUM(operating_profit) * 1.0 / SUM(total_sales) AS profit_margin
FROM dbo.adidas_sales
WHERE YEAR(invoice_date) = 2021
GROUP BY sales_method
ORDER BY total_profit DESC;

-- Notes: In-store sales generate the highest overall revenue and profit,
-- but online sales achieve the highest profit margins
-- (~39%), indicating greater efficiency despite lower sales volume.

--- Q3 (retailer contribution) ---

SELECT 
    Retailer, 
    SUM(operating_profit) AS total_profit, 
    SUM(total_sales) AS total_revenue, 
    SUM(operating_profit) * 1.0 / SUM(total_sales) AS profit_margin
FROM dbo.adidas_sales
WHERE YEAR(invoice_date) = 2021
GROUP BY Retailer
ORDER BY total_profit DESC;

-- Sports Direct leads in both total profit and efficiency (~41% margin), making it the strongest overall retail partner
-- Walmart is most inefficient with lowest profit and profit margin (~34%). 
-- Most retailers cluster within a similar range (~36–37%), suggesting balanced performance across partners.


