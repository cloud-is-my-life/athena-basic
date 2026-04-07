-- 6단계: 윈도우 함수 (Window Functions)
-- RANK, ROW_NUMBER, LAG 등을 활용한 고급 분석입니다.

-- 카테고리 내 매출 순위
SELECT
    category,
    product_name,
    SUM(total_price) AS product_revenue,
    RANK() OVER (
        PARTITION BY category
        ORDER BY SUM(total_price) DESC
    ) AS rank_in_category
FROM shop_db.orders_csv
WHERE status = '완료'
GROUP BY category, product_name
ORDER BY category, rank_in_category;

-- 고객별 주문 순서 부여 (첫 구매 / N번째 구매 파악)
SELECT
    customer_id,
    customer_name,
    order_id,
    product_name,
    order_date,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS purchase_seq
FROM shop_db.orders_csv
ORDER BY customer_id, purchase_seq;

-- 월별 누적 매출
SELECT
    year_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY year_month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM (
    SELECT
        SUBSTR(order_date, 1, 7)  AS year_month,
        SUM(total_price)           AS monthly_revenue
    FROM shop_db.orders_csv
    WHERE status = '완료'
    GROUP BY SUBSTR(order_date, 1, 7)
) monthly
ORDER BY year_month;
