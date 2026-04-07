-- 1단계: CSV 파일을 읽는 외부 테이블 생성
-- S3에 업로드한 order.csv 파일을 가리키는 External Table을 만듭니다.
-- LOCATION의 경로를 실제 S3 버킷 경로로 변경하세요.

CREATE EXTERNAL TABLE IF NOT EXISTS shop_db.orders_csv (
    order_id      STRING,
    customer_id   STRING,
    customer_name STRING,
    product_id    STRING,
    product_name  STRING,
    category      STRING,
    quantity      INT,
    unit_price    INT,
    total_price   INT,
    order_date    STRING,
    status        STRING,
    region        STRING
)
ROW FORMAT DELIMITED
    FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION 's3://YOUR-BUCKET/csv/'
TBLPROPERTIES ('skip.header.line.count' = '1');
