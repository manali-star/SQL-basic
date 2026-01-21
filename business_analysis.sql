-- Combine orders with customer details
SELECT o.order_id, o.order_date, c.customer_id, c.customer_name, c.region
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Validation: check if order counts match
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS joined_orders
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Find customers who never placed any orders
SELECT c.customer_id, c.customer_name, c.region
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Calculate total revenue per product
SELECT p.product_id, p.product_name,
       SUM(o.quantity * o.price_per_unit) AS total_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- Category-wise revenue distribution
SELECT cat.category_id, cat.category_name,
       SUM(o.quantity * o.price_per_unit) AS category_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
INNER JOIN categories cat ON p.category_id = cat.category_id
GROUP BY cat.category_id, cat.category_name
ORDER BY category_revenue DESC;

-- Sales in region 'West' between Jan 1 and Mar 31, 2025
SELECT o.order_id, o.order_date, c.customer_name, p.product_name,
       (o.quantity * o.price_per_unit) AS revenue
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE c.region = 'West'
  AND o.order_date BETWEEN '2025-01-01' AND '2025-03-31';
  
  