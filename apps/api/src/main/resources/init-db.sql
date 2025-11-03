-- =====================================================
-- Fresh E-commerce - Database Initialization
-- PostgreSQL 15+
-- =====================================================

-- 데이터베이스 생성
CREATE DATABASE fresh_db
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.utf8'
    LC_CTYPE = 'en_US.utf8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1;

-- 연결
\c fresh_db;

-- 확장 모듈 설치 (필요시)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm"; -- 텍스트 검색 성능 향상

-- 완료 메시지
SELECT 'Database fresh_db created successfully!' as message;

