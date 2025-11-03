# Fresh E-commerce Database Guide

## 📚 목차
- [데이터베이스 구조](#데이터베이스-구조)
- [설치 및 설정](#설치-및-설정)
- [테이블 설명](#테이블-설명)
- [쿼리 예제](#쿼리-예제)

## 🗄️ 데이터베이스 구조

### ERD 개요
```
Users (사용자)
  ├─ Orders (주문)
  │   └─ OrderItems (주문 항목)
  ├─ Carts (장바구니)
  │   └─ CartItems (장바구니 항목)
  ├─ Reviews (리뷰)
  ├─ Wishlists (찜)
  ├─ Addresses (배송지)
  └─ UserCoupons (사용자 쿠폰)

Categories (카테고리)
  └─ Products (상품)
      ├─ ProductImages (상품 이미지)
      ├─ Reviews (리뷰)
      ├─ OrderItems (주문 항목)
      ├─ CartItems (장바구니 항목)
      └─ Wishlists (찜)

Coupons (쿠폰)
  └─ UserCoupons (사용자 쿠폰)
```

## 🚀 설치 및 설정

### 1. Docker로 PostgreSQL 실행

```bash
# PostgreSQL 컨테이너 시작
docker run -d \
  --name fresh-postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=fresh_db \
  -p 5432:5432 \
  postgres:15-alpine
```

### 2. 자동 설정 스크립트 사용

```bash
cd /Users/jhk/Dev/fresh-ecommerce/apps/api

# 실행 권한 부여
chmod +x database-setup.sh

# 스크립트 실행
./database-setup.sh
```

### 3. 수동 설정

```bash
# 데이터베이스 생성
docker exec -i fresh-postgres psql -U postgres < src/main/resources/init-db.sql

# 스키마 생성
docker exec -i fresh-postgres psql -U postgres -d fresh_db < src/main/resources/schema.sql
```

### 4. 데이터베이스 접속

```bash
# CLI로 접속
docker exec -it fresh-postgres psql -U postgres -d fresh_db

# 또는 GUI 도구 사용
# - DBeaver
# - pgAdmin
# - DataGrip

# 연결 정보:
# Host: localhost
# Port: 5432
# Database: fresh_db
# Username: postgres
# Password: postgres
```

## 📊 테이블 설명

### 1. USERS (사용자)
```sql
-- 컬럼 설명
id              -- 사용자 ID (자동 증가)
email           -- 이메일 (고유, 필수)
password        -- 비밀번호 (BCrypt 해시)
name            -- 이름
phone           -- 전화번호
role            -- 역할 (CUSTOMER, ADMIN, SELLER)
status          -- 상태 (ACTIVE, SUSPENDED, DELETED)
created_at      -- 생성일시
updated_at      -- 수정일시
```

### 2. PRODUCTS (상품)
```sql
-- 컬럼 설명
id                  -- 상품 ID
category_id         -- 카테고리 ID
seller_id           -- 판매자 ID
name                -- 상품명
description         -- 설명
price               -- 정가
discount_price      -- 할인가
stock_quantity      -- 재고 수량
unit                -- 단위 (개, kg, box 등)
origin              -- 원산지
image_url           -- 대표 이미지 URL
is_featured         -- 특가 상품 여부
status              -- 상태 (ACTIVE, OUT_OF_STOCK, DISCONTINUED)
view_count          -- 조회수
created_at          -- 등록일시
updated_at          -- 수정일시
```

### 3. ORDERS (주문)
```sql
-- 주문 상태 흐름
PENDING (대기) → CONFIRMED (확인) → PREPARING (준비) 
  → SHIPPING (배송중) → DELIVERED (배송완료)
  
-- 또는
PENDING → CANCELLED (취소)
DELIVERED → REFUNDED (환불)

-- 결제 상태
PENDING (대기) → COMPLETED (완료)
PENDING → FAILED (실패)
COMPLETED → REFUNDED (환불)
```

### 4. REVIEWS (리뷰)
```sql
-- 평점 시스템
rating          -- 1~5점 (필수)
is_verified     -- 구매 확정 리뷰 여부
helpful_count   -- 도움됨 카운트
```

## 🔍 쿼리 예제

### 사용자 조회
```sql
-- 모든 활성 사용자
SELECT * FROM users WHERE status = 'ACTIVE';

-- 이메일로 사용자 찾기
SELECT * FROM users WHERE email = 'user@example.com';

-- 역할별 사용자 수
SELECT role, COUNT(*) as count 
FROM users 
GROUP BY role;
```

### 상품 조회
```sql
-- 특가 상품 목록
SELECT p.*, c.name as category_name
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE p.is_featured = true AND p.status = 'ACTIVE'
ORDER BY p.created_at DESC;

-- 카테고리별 상품 (평균 평점 포함)
SELECT 
    p.*,
    c.name as category_name,
    COALESCE(AVG(r.rating), 0) as avg_rating,
    COUNT(r.id) as review_count
FROM products p
JOIN categories c ON p.category_id = c.id
LEFT JOIN reviews r ON p.id = r.product_id
WHERE c.code = 'vegetables'
GROUP BY p.id, c.name
ORDER BY avg_rating DESC;

-- 재고 부족 상품
SELECT name, stock_quantity 
FROM products 
WHERE stock_quantity < 10 AND status = 'ACTIVE'
ORDER BY stock_quantity ASC;
```

### 주문 조회
```sql
-- 사용자별 주문 내역
SELECT 
    o.*,
    u.name as user_name,
    u.email as user_email
FROM orders o
JOIN users u ON o.user_id = u.id
WHERE u.id = 1
ORDER BY o.created_at DESC;

-- 오늘의 주문 통계
SELECT 
    COUNT(*) as total_orders,
    SUM(final_amount) as total_sales,
    AVG(final_amount) as avg_order_amount
FROM orders
WHERE DATE(created_at) = CURRENT_DATE;

-- 주문 상태별 집계
SELECT 
    status,
    COUNT(*) as count,
    SUM(final_amount) as total_amount
FROM orders
GROUP BY status
ORDER BY count DESC;
```

### 장바구니 조회
```sql
-- 사용자 장바구니 내역 (상품 정보 포함)
SELECT 
    ci.*,
    p.name as product_name,
    p.price,
    p.discount_price,
    (ci.quantity * COALESCE(p.discount_price, p.price)) as subtotal
FROM cart_items ci
JOIN carts c ON ci.cart_id = c.id
JOIN products p ON ci.product_id = p.id
WHERE c.user_id = 1;

-- 장바구니 총액
SELECT 
    c.user_id,
    u.name,
    COUNT(ci.id) as item_count,
    SUM(ci.quantity * COALESCE(p.discount_price, p.price)) as total_amount
FROM carts c
JOIN users u ON c.user_id = u.id
LEFT JOIN cart_items ci ON c.id = ci.cart_id
LEFT JOIN products p ON ci.product_id = p.id
WHERE c.user_id = 1
GROUP BY c.user_id, u.name;
```

### 리뷰 조회
```sql
-- 상품별 리뷰 (최근순)
SELECT 
    r.*,
    u.name as reviewer_name,
    p.name as product_name
FROM reviews r
JOIN users u ON r.user_id = u.id
JOIN products p ON r.product_id = p.id
WHERE p.id = 1
ORDER BY r.created_at DESC;

-- 평점 분포
SELECT 
    rating,
    COUNT(*) as count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) as percentage
FROM reviews
WHERE product_id = 1
GROUP BY rating
ORDER BY rating DESC;
```

### 통계 쿼리
```sql
-- 베스트셀러 상품 (최근 30일)
SELECT 
    p.id,
    p.name,
    COUNT(oi.id) as order_count,
    SUM(oi.quantity) as total_sold,
    SUM(oi.subtotal) as total_revenue
FROM products p
JOIN order_items oi ON p.id = oi.product_id
JOIN orders o ON oi.order_id = o.id
WHERE o.created_at >= CURRENT_DATE - INTERVAL '30 days'
    AND o.status IN ('CONFIRMED', 'PREPARING', 'SHIPPING', 'DELIVERED')
GROUP BY p.id, p.name
ORDER BY total_sold DESC
LIMIT 10;

-- 월별 매출 통계
SELECT 
    DATE_TRUNC('month', created_at) as month,
    COUNT(*) as order_count,
    SUM(final_amount) as total_sales,
    AVG(final_amount) as avg_order_value
FROM orders
WHERE status IN ('CONFIRMED', 'PREPARING', 'SHIPPING', 'DELIVERED')
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month DESC;

-- 고객 구매 패턴
SELECT 
    u.id,
    u.name,
    u.email,
    COUNT(DISTINCT o.id) as order_count,
    SUM(o.final_amount) as lifetime_value,
    AVG(o.final_amount) as avg_order_value,
    MAX(o.created_at) as last_order_date
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE u.role = 'CUSTOMER'
GROUP BY u.id, u.name, u.email
HAVING COUNT(o.id) > 0
ORDER BY lifetime_value DESC;
```

## 🔧 유지보수

### 백업
```bash
# 전체 데이터베이스 백업
docker exec fresh-postgres pg_dump -U postgres fresh_db > backup_$(date +%Y%m%d).sql

# 특정 테이블만 백업
docker exec fresh-postgres pg_dump -U postgres -t users fresh_db > users_backup.sql
```

### 복원
```bash
# 백업 파일로부터 복원
docker exec -i fresh-postgres psql -U postgres -d fresh_db < backup_20241014.sql
```

### 인덱스 재구축
```sql
-- 모든 인덱스 재구축
REINDEX DATABASE fresh_db;

-- 특정 테이블 인덱스 재구축
REINDEX TABLE products;
```

### 통계 업데이트
```sql
-- 통계 정보 업데이트 (쿼리 성능 향상)
ANALYZE;

-- 특정 테이블
ANALYZE products;
```

## 📝 주의사항

1. **프로덕션 환경**
   - `ddl-auto: update` 대신 `validate` 사용
   - 마이그레이션 도구 사용 (Flyway, Liquibase)
   - 정기적인 백업 필수

2. **성능 최적화**
   - 인덱스 정기 점검
   - 쿼리 실행 계획 분석 (`EXPLAIN ANALYZE`)
   - 연결 풀 설정 확인

3. **보안**
   - 강력한 비밀번호 사용
   - 불필요한 권한 제한
   - SSL/TLS 연결 사용

## 🔗 참고 링크

- [PostgreSQL 공식 문서](https://www.postgresql.org/docs/)
- [Spring Data JPA](https://spring.io/projects/spring-data-jpa)
- [Flyway Migration](https://flywaydb.org/)

