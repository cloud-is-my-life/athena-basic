-- 2단계: JSON 파일을 읽는 외부 테이블 생성
-- S3에 업로드한 order.json 파일(JSON Lines 형식)을 가리키는 External Table을 만듭니다.
-- LOCATION의 경로를 실제 S3 버킷 경로로 변경하세요.

CREATE EXTERNAL TABLE IF NOT EXISTS shop_db.orders_json (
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
ROW FORMAT SERDE 'org.openx.data.jsonserde.JsonSerDe'
WITH SERDEPROPERTIES (
    'serialization.format' = '1'
)
STORED AS INPUTFORMAT  'org.apache.hadoop.mapred.TextInputFormat'
          OUTPUTFORMAT 'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION 's3://athena-basic-cloudismylife/json/';
