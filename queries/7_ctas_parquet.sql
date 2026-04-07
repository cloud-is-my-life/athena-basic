-- 7단계: CTAS (Create Table As Select) — Parquet 변환
-- CSV/JSON 원본을 Parquet 포맷으로 변환하여 저장합니다.
-- Parquet은 컬럼형 포맷으로 Athena 쿼리 비용과 속도를 크게 줄여줍니다.
-- LOCATION의 경로를 실제 S3 버킷 경로로 변경하세요.

CREATE TABLE shop_db.orders_parquet
WITH (
    format           = 'PARQUET',
    parquet_compression = 'SNAPPY',
    external_location = 's3://YOUR-BUCKET/athena-basic/parquet/orders/'
) AS
SELECT
    order_id,
    customer_id,
    customer_name,
    product_id,
    product_name,
    category,
    quantity,
    unit_price,
    total_price,
    DATE(order_date)              AS order_date,   -- STRING → DATE 타입으로 변환
    status,
    region,
    SUBSTR(order_date, 1, 7)      AS year_month    -- 분석용 파생 컬럼 추가
FROM shop_db.orders_csv;

-- 변환 결과 확인
SELECT * FROM shop_db.orders_parquet LIMIT 5;
