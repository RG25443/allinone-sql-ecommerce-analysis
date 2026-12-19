USE tejasshop;

-- 1. Order Status Breakdown: Count how many orders are Delivered, Cancelled, and Pending
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- 2. Payment Mode Revenue: Find total money collected by each payment method (highest first)
SELECT payment_mode, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_mode
ORDER BY total_amount DESC;

-- 3. Customer Count by City: See which cities have the most customers
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- 4. Customer Orders List: Show each customer's name, city, order date, and status
SELECT c.name, c.city, o.order_date, o.order_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date;


-- 5. Delivered Product Performance: Calculate units sold and revenue per product for delivered orders only
SELECT p.product_name, p.category,SUM(oi.quantity) AS total_units_sold ,SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name, p.category
ORDER BY total_revenue DESC;


-- 6. Order Payment Status Audit: Show all orders with paid amount (0 if unpaid) and Paid/Unpaid label
SELECT 
    o.order_id,
    c.name AS customer_name,
    o.order_status,
    COALESCE(p.amount, 0) AS paid_amount,
    CASE 
        WHEN p.payment_id IS NOT NULL THEN 'Paid'
        ELSE 'Unpaid'
    END AS payment_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
ORDER BY o.order_id;


-- 7. Top Spending Customers & Tiers: Show order count, total spend, and High Value (>=2000) vs Standard tier
SELECT 
    c.name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(p.amount) AS total_spent,
    CASE 
        WHEN SUM(p.amount) >= 2000 THEN 'High Value'
        ELSE 'Standard'
    END AS customer_tier
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC;


-- 8. Low Stock Alert: List products with fewer than 100 units in stock, lowest first
SELECT product_name, category, price, stock
FROM products
WHERE stock < 100
ORDER BY stock ASC;


-- 9. Category Revenue Comparison: Check delivered revenue by product category
SELECT p.category, SUM(oi.quantity * p.price) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;


-- 10. Multi-Item Orders: Find orders where total quantity bought is greater than 1
SELECT o.order_id, c.name AS customer_name, SUM(oi.quantity) AS total_items
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.name
HAVING SUM(oi.quantity) > 1
ORDER BY total_items DESC;

-- 11. Customers With No Orders Yet: Find signed-up customers who have not placed an order
SELECT c.customer_id, c.name, c.email, c.city, c.signup_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- 12. Average Payment by Mode: Compare payment count, total amount, and average payment per method
SELECT 
    payment_mode,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount,
    ROUND(AVG(amount), 2) AS avg_payment_amount
FROM payments
GROUP BY payment_mode
ORDER BY avg_payment_amount DESC;


