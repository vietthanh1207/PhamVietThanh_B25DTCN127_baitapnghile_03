SELECT SUM(od.total_price) AS tong_doanh_thu
FROM orders o
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed';

SELECT 
    category AS ten_danh_muc,
    COUNT(*) AS so_luong_san_pham,
    AVG(price) AS gia_trung_binh
FROM products
GROUP BY category;

SELECT 
    c.full_name,
    SUM(od.total_price) AS tong_tien_da_chi
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500000;

SELECT *
FROM products
WHERE price > (SELECT AVG(price) FROM products);