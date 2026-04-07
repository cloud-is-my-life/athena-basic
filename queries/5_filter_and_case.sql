-- 5단계: 조건 필터링 & CASE 분류
-- WHERE 조건 조합과 CASE WHEN으로 데이터를 가공합니다.

-- 주문 금액 구간별 분류
SELECT
    order_id,
    customer_name,
    product_name,
    total_price,
    CASE
        WHEN total_price >= 300000 THEN '고액'
        WHEN total_price >= 100000 THEN '중액'
        ELSE '소액'
    END AS price_tier
FROM shop_db.orders_csv
ORDER BY total_price DESC;

-- 취소율 계산 (상태별 건수 및 비율)
SELECT
    status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct
FROM shop_db.orders_csv
GROUP BY status
ORDER BY order_count DESC;

-- 특정 기간 + 특정 지역 필터 조합
SELECT
    order_id,
    customer_name,
    product_name,
    total_price,
    order_date
FROM shop_db.orders_csv
WHERE status = '완료'
  AND region IN ('서울', '부산')
  AND order_date BETWEEN '2024-02-01' AND '2024-03-31'
ORDER BY order_date;
