-- 4단계: 집계 분석
-- GROUP BY를 활용해 카테고리별, 지역별, 고객별 통계를 냅니다.

-- 카테고리별 총 매출 및 주문 수
SELECT
    category,
    COUNT(*)              AS order_count,
    SUM(quantity)         AS total_quantity,
    SUM(total_price)      AS total_revenue,
    AVG(total_price)      AS avg_order_price
FROM shop_db.orders_csv
WHERE status = '완료'
GROUP BY category
ORDER BY total_revenue DESC;

-- 지역별 매출 순위
SELECT
    region,
    COUNT(*)         AS order_count,
    SUM(total_price) AS total_revenue
FROM shop_db.orders_csv
WHERE status = '완료'
GROUP BY region
ORDER BY total_revenue DESC;

-- 고객별 구매 금액 TOP 5
SELECT
    customer_id,
    customer_name,
    COUNT(*)         AS order_count,
    SUM(total_price) AS total_spent
FROM shop_db.orders_csv
WHERE status = '완료'
GROUP BY customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 월별 매출 추이
SELECT
    SUBSTR(order_date, 1, 7)  AS year_month,
    COUNT(*)                   AS order_count,
    SUM(total_price)           AS monthly_revenue
FROM shop_db.orders_csv
WHERE status = '완료'
GROUP BY SUBSTR(order_date, 1, 7)
ORDER BY year_month;
