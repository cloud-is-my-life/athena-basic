-- 3단계: 기본 조회
-- 전체 주문 목록을 확인합니다.

-- 전체 주문 조회 (최신순)
SELECT *
FROM shop_db.orders_csv
ORDER BY order_date DESC;

-- 완료된 주문만 조회
SELECT
    order_id,
    customer_name,
    product_name,
    total_price,
    order_date
FROM shop_db.orders_csv
WHERE status = '완료'
ORDER BY order_date;

-- 특정 카테고리 주문 조회 (전자기기)
SELECT
    order_id,
    customer_name,
    product_name,
    quantity,
    unit_price,
    total_price
FROM shop_db.orders_csv
WHERE category = '전자기기'
ORDER BY total_price DESC;
