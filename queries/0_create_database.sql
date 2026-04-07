-- 0단계: 데이터베이스 생성
-- Athena에서 데이터베이스(= Glue Data Catalog의 데이터베이스)를 만듭니다.

CREATE DATABASE IF NOT EXISTS shop_db
COMMENT 'E-Commerce 주문 분석용 데이터베이스';
