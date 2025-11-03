-- =====================================================
-- Fresh E-commerce - Sample Data
-- 테스트 및 개발용 샘플 데이터
-- =====================================================

-- =====================================================
-- 1. 카테고리 샘플 데이터
-- =====================================================
INSERT INTO categories (name, code, description, display_order, is_active) VALUES
    ('채소', 'vegetables', '신선한 제철 채소', 1, true),
    ('과일', 'fruits', '달콤하고 신선한 과일', 2, true),
    ('수산·해산', 'seafood', '바다에서 직송한 신선한 해산물', 3, true),
    ('정육·계란', 'meat', '신선한 육류 및 무항생제 계란', 4, true),
    ('유제품', 'dairy', '신선한 우유 및 유제품', 5, true),
    ('베이커리', 'bakery', '매일 아침 구운 신선한 빵', 6, true)
ON CONFLICT (code) DO NOTHING;

-- =====================================================
-- 2. 테스트 사용자 (비밀번호: Test1234!@)
-- =====================================================
-- BCrypt 해시 (Spring Security BCryptPasswordEncoder로 생성)
INSERT INTO users (email, password, name, phone, role, status) VALUES
    ('customer@fresh.com', '$2a$10$JM/qSc4KVkY/x5hE6sTtyexvm6KuOcEVQIy8LyRVe0z0xrPMnR1ze', '고객1', '010-1111-1111', 'CUSTOMER', 'ACTIVE'),
    ('seller@fresh.com', '$2a$10$JM/qSc4KVkY/x5hE6sTtyexvm6KuOcEVQIy8LyRVe0z0xrPMnR1ze', '판매자1', '010-2222-2222', 'SELLER', 'ACTIVE'),
    ('admin@fresh.com', '$2a$10$JM/qSc4KVkY/x5hE6sTtyexvm6KuOcEVQIy8LyRVe0z0xrPMnR1ze', '관리자', '02-1234-5678', 'ADMIN', 'ACTIVE')
ON CONFLICT (email) DO NOTHING;

-- =====================================================
-- 3. 상품 샘플 데이터
-- =====================================================
INSERT INTO products (category_id, seller_id, name, description, price, discount_price, stock_quantity, unit, origin, image_url, is_featured, status) VALUES
    -- 채소
    (1, 2, '유기농 토마토', '달콤하고 싱싱한 유기농 토마토입니다.', 12900, 9900, 50, '1kg', '경기 화성', 'https://via.placeholder.com/300?text=Tomato', true, 'ACTIVE'),
    (1, 2, '신선한 양상추', '아삭아삭한 국내산 양상추', 4900, 3900, 30, '1개', '강원 평창', 'https://via.placeholder.com/300?text=Lettuce', true, 'ACTIVE'),
    (1, 2, '무농약 시금치', '영양 가득 무농약 시금치', 5900, 4900, 40, '500g', '전남 나주', 'https://via.placeholder.com/300?text=Spinach', true, 'ACTIVE'),
    (1, 2, '애호박', '신선한 애호박', 3900, NULL, 60, '2개', '충남 천안', 'https://via.placeholder.com/300?text=Zucchini', false, 'ACTIVE'),
    (1, 2, '브로콜리', '비타민 풍부한 브로콜리', 6900, 5900, 25, '1개', '제주', 'https://via.placeholder.com/300?text=Broccoli', false, 'ACTIVE'),
    
    -- 과일
    (2, 2, '제주 감귤', '달콤한 제주 감귤', 15900, 12900, 80, '2kg', '제주', 'https://via.placeholder.com/300?text=Tangerine', true, 'ACTIVE'),
    (2, 2, '국내산 딸기', '달콤하고 향긋한 국내산 딸기', 19900, 16900, 20, '500g', '충남 논산', 'https://via.placeholder.com/300?text=Strawberry', true, 'ACTIVE'),
    (2, 2, '사과', '아삭한 사과', 14900, 12900, 50, '1.5kg', '경북 문경', 'https://via.placeholder.com/300?text=Apple', false, 'ACTIVE'),
    (2, 2, '바나나', '필리핀 바나나', 5900, NULL, 100, '1송이', '필리핀', 'https://via.placeholder.com/300?text=Banana', false, 'ACTIVE'),
    (2, 2, '샤인머스캣', '프리미엄 샤인머스캣', 39900, 35900, 15, '1kg', '경북 김천', 'https://via.placeholder.com/300?text=Grape', true, 'ACTIVE'),
    
    -- 정육·계란
    (4, 2, '국내산 계란', '무항생제 계란', 8900, 7900, 100, '30구', '국내산', 'https://via.placeholder.com/300?text=Eggs', true, 'ACTIVE'),
    (4, 2, '한우 등심', '1등급 한우 등심', 49900, 45900, 10, '500g', '국내산', 'https://via.placeholder.com/300?text=Beef', false, 'ACTIVE'),
    (4, 2, '국내산 돼지고기', '신선한 삼겹살', 19900, 17900, 30, '1kg', '국내산', 'https://via.placeholder.com/300?text=Pork', false, 'ACTIVE'),
    
    -- 유제품
    (5, 2, '유기농 우유', '목장에서 직송한 신선한 우유', 6900, 5900, 50, '1L', '국내산', 'https://via.placeholder.com/300?text=Milk', true, 'ACTIVE'),
    (5, 2, '그릭 요거트', '고단백 그릭 요거트', 8900, NULL, 40, '500g', '국내산', 'https://via.placeholder.com/300?text=Yogurt', false, 'ACTIVE'),
    (5, 2, '체다 치즈', '진한 체다 치즈', 12900, 10900, 25, '200g', '뉴질랜드', 'https://via.placeholder.com/300?text=Cheese', false, 'ACTIVE'),
    
    -- 베이커리
    (6, 2, '신선한 바게트', '매일 아침 구운 바게트', 4500, 3500, 40, '1개', '국내', 'https://via.placeholder.com/300?text=Baguette', true, 'ACTIVE'),
    (6, 2, '크루아상', '버터 풍미 가득 크루아상', 6900, NULL, 30, '4개', '국내', 'https://via.placeholder.com/300?text=Croissant', false, 'ACTIVE'),
    (6, 2, '식빵', '부드러운 식빵', 5900, 4900, 50, '1개', '국내', 'https://via.placeholder.com/300?text=Bread', false, 'ACTIVE')
ON CONFLICT DO NOTHING;

-- =====================================================
-- 4. 배송지 샘플 데이터
-- =====================================================
INSERT INTO addresses (user_id, recipient_name, phone, postal_code, address, address_detail, is_default, alias) VALUES
    (1, '고객1', '010-1111-1111', '06234', '서울특별시 강남구 테헤란로 123', '101동 1001호', true, '집'),
    (1, '김철수', '010-1111-2222', '13494', '경기도 성남시 분당구 판교역로 231', '에이동 503호', false, '회사')
ON CONFLICT DO NOTHING;

-- =====================================================
-- 5. 장바구니 샘플 데이터
-- =====================================================
INSERT INTO carts (user_id) VALUES (1)
ON CONFLICT (user_id) DO NOTHING;

INSERT INTO cart_items (cart_id, product_id, quantity) 
SELECT 
    (SELECT id FROM carts WHERE user_id = 1),
    p.id,
    2
FROM products p
WHERE p.name IN ('유기농 토마토', '제주 감귤', '국내산 계란')
ON CONFLICT (cart_id, product_id) DO NOTHING;

-- =====================================================
-- 6. 찜 목록 샘플 데이터
-- =====================================================
INSERT INTO wishlists (user_id, product_id)
SELECT 1, p.id
FROM products p
WHERE p.is_featured = true
LIMIT 5
ON CONFLICT (user_id, product_id) DO NOTHING;

-- =====================================================
-- 7. 쿠폰 샘플 데이터
-- =====================================================
INSERT INTO coupons (code, name, discount_type, discount_value, min_purchase_amount, max_discount_amount, usage_limit, valid_from, valid_until, is_active) VALUES
    ('WELCOME10', '신규 가입 10% 할인', 'PERCENTAGE', 10, 30000, 5000, 1000, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '30 days', true),
    ('FRESH5000', '5천원 즉시 할인', 'FIXED_AMOUNT', 5000, 50000, NULL, 500, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '7 days', true),
    ('VIP20', 'VIP 회원 20% 할인', 'PERCENTAGE', 20, 100000, 20000, 100, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '90 days', true)
ON CONFLICT (code) DO NOTHING;

-- 사용자에게 쿠폰 발급
INSERT INTO user_coupons (user_id, coupon_id) 
SELECT 1, id FROM coupons WHERE code IN ('WELCOME10', 'FRESH5000')
ON CONFLICT DO NOTHING;

-- =====================================================
-- 8. 샘플 주문 데이터
-- =====================================================
INSERT INTO orders (
    user_id, order_number, 
    recipient_name, phone, postal_code, address, address_detail,
    total_amount, discount_amount, delivery_fee, final_amount,
    status, payment_method, payment_status,
    order_memo, delivery_memo,
    created_at
) VALUES
    (1, 'ORD-2024101401', 
     '고객1', '010-1111-1111', '06234', '서울특별시 강남구 테헤란로 123', '101동 1001호',
     32700, 0, 3000, 35700,
     'DELIVERED', 'CARD', 'COMPLETED',
     '부재시 문앞에 놔주세요', '부재시 문앞',
     CURRENT_TIMESTAMP - INTERVAL '7 days'),
     
    (1, 'ORD-2024101402',
     '고객1', '010-1111-1111', '06234', '서울특별시 강남구 테헤란로 123', '101동 1001호',
     25800, 2000, 3000, 26800,
     'SHIPPING', 'CARD', 'COMPLETED',
     NULL, '경비실에 맡겨주세요',
     CURRENT_TIMESTAMP - INTERVAL '1 day'),
     
    (1, 'ORD-2024101403',
     '고객1', '010-1111-1111', '06234', '서울특별시 강남구 테헤란로 123', '101동 1001호',
     45800, 5000, 0, 40800,
     'PREPARING', 'CARD', 'COMPLETED',
     NULL, NULL,
     CURRENT_TIMESTAMP - INTERVAL '3 hours')
ON CONFLICT (order_number) DO NOTHING;

-- 주문 항목 추가
INSERT INTO order_items (order_id, product_id, product_name, product_price, discount_price, quantity, subtotal)
SELECT 
    (SELECT id FROM orders WHERE order_number = 'ORD-2024101401'),
    p.id, p.name, p.price, p.discount_price, 2,
    2 * COALESCE(p.discount_price, p.price)
FROM products p
WHERE p.name = '유기농 토마토'
ON CONFLICT DO NOTHING;

INSERT INTO order_items (order_id, product_id, product_name, product_price, discount_price, quantity, subtotal)
SELECT 
    (SELECT id FROM orders WHERE order_number = 'ORD-2024101401'),
    p.id, p.name, p.price, p.discount_price, 1,
    1 * COALESCE(p.discount_price, p.price)
FROM products p
WHERE p.name = '제주 감귤'
ON CONFLICT DO NOTHING;

-- =====================================================
-- 9. 리뷰 샘플 데이터
-- =====================================================
INSERT INTO reviews (product_id, user_id, rating, title, content, is_verified)
SELECT 
    p.id, 1, 5, 
    '정말 맛있어요!', 
    '신선하고 맛있습니다. 다음에도 주문할게요!',
    true
FROM products p
WHERE p.name = '유기농 토마토'
ON CONFLICT DO NOTHING;

INSERT INTO reviews (product_id, user_id, rating, title, content, is_verified)
SELECT 
    p.id, 1, 4,
    '괜찮아요',
    '배송도 빠르고 품질도 좋네요. 약간 비싼감이 있지만 만족합니다.',
    true
FROM products p
WHERE p.name = '제주 감귤'
ON CONFLICT DO NOTHING;

-- =====================================================
-- 완료 메시지
-- =====================================================
SELECT 
    '샘플 데이터 삽입 완료!' as message,
    (SELECT COUNT(*) FROM users) as users_count,
    (SELECT COUNT(*) FROM products) as products_count,
    (SELECT COUNT(*) FROM orders) as orders_count,
    (SELECT COUNT(*) FROM reviews) as reviews_count;

