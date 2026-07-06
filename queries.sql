-- QUERY 1: Revenue by Region
CREATE VIEW regional_revenue AS
SELECT
    region,
    SUM(price * quantity) AS revenue
FROM sales
GROUP BY region;

-- QUERY 2: Top Products
CREATE VIEW top_products AS
SELECT 
    s.product_id,
    p.product_name,
    SUM(p.price * s.quantity) AS revenue
FROM sales s
INNER JOIN products p ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- QUERY 3: Monthly Trends with LAG
WITH monthly_revenue AS (
    SELECT
        MONTHNAME(sale_date) AS month_name,
        MONTH(sale_date) AS month_num,
        SUM(price * quantity) AS revenue
    FROM sales
    GROUP BY MONTH(sale_date), MONTHNAME(sale_date)
),
trends AS (
    SELECT 
        month_name,
        revenue,
        LAG(revenue) OVER(ORDER BY month_num) AS previous_revenue,
        revenue - LAG(revenue) OVER(ORDER BY month_num) AS growth
    FROM monthly_revenue
)

-- QUERY 4: Top Customers with Ranking

SELECT
    customer_id,
    name,
    email,
    phone_number,
    spendings,
    ROW_NUMBER() OVER(ORDER BY spendings DESC) AS ranking
FROM (
    SELECT
        c.customer_id,
        c.name,
        c.email,
        c.phone_number,
        SUM(s.quantity * s.price) AS spendings
    FROM sales s
    INNER JOIN customers c ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.name, c.email, c.phone_number
) AS customer_data
ORDER BY rank;


-- Regional performance analysis
CREATE VIEW regions_analysis AS
SELECT     
    region,
    COUNT(*) AS total_sales,
    SUM(quantity * price) AS total_revenue,
    AVG(quantity * price) AS average_revenue
FROM sales
GROUP BY region;
