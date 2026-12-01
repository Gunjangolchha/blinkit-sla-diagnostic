-- 01(a) WHERE: stores in Mumbai
SELECT store_id, store_name, city, cluster
FROM dark_stores
WHERE city = 'Mumbai'
ORDER BY store_id;

-- 01(b) DISTINCT: list of clusters
SELECT DISTINCT cluster
FROM dark_stores
ORDER BY cluster;

-- 01(c) LIKE with %: stores whose name starts with Powai
SELECT store_id, store_name, city, cluster
FROM dark_stores
WHERE store_name LIKE 'Powai%'
ORDER BY store_id;

-- 01(d) ORDER BY + LIMIT: five slowest delivered orders; ties by order_id
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;

-- 01(e) BETWEEN: delivered orders taking 11 to 15 minutes inclusive
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
  AND delivery_minutes BETWEEN 11 AND 15
ORDER BY order_id;

-- 01(f) IS NULL: orders with no delivery time
SELECT order_id, status, delivery_minutes
FROM orders
WHERE delivery_minutes IS NULL
ORDER BY order_id;

-- 01(g) temporary calculated column with alias
SELECT order_id, delivery_minutes,
       delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered'
ORDER BY order_id;
