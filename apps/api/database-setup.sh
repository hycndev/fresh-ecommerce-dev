#!/bin/bash

# =====================================================
# Fresh E-commerce Database Setup Script
# =====================================================

set -e

echo "🚀 Fresh E-commerce Database Setup"
echo "======================================"

# 환경 변수
DB_HOST=${DB_HOST:-localhost}
DB_PORT=${DB_PORT:-5432}
DB_USER=${DB_USER:-postgres}
DB_PASSWORD=${DB_PASSWORD:-postgres}
DB_NAME=${DB_NAME:-fresh_db}

echo "📊 Database Configuration:"
echo "  Host: $DB_HOST"
echo "  Port: $DB_PORT"
echo "  User: $DB_USER"
echo "  Database: $DB_NAME"
echo ""

# Docker를 사용하는 경우
if docker ps | grep -q fresh-postgres; then
    echo "✅ Docker PostgreSQL container is running"
    
    # 데이터베이스가 이미 존재하는지 확인
    DB_EXISTS=$(docker exec fresh-postgres psql -U $DB_USER -tAc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'" 2>/dev/null || echo "")
    
    if [ "$DB_EXISTS" = "1" ]; then
        echo "⚠️  Database '$DB_NAME' already exists"
        read -p "Do you want to drop and recreate it? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo "🗑️  Dropping existing database..."
            docker exec fresh-postgres psql -U $DB_USER -c "DROP DATABASE IF EXISTS $DB_NAME;" 2>/dev/null || true
            echo "📦 Creating new database..."
            docker exec fresh-postgres psql -U $DB_USER -c "CREATE DATABASE $DB_NAME ENCODING 'UTF8';"
        fi
    else
        echo "📦 Creating database '$DB_NAME'..."
        docker exec fresh-postgres psql -U $DB_USER -c "CREATE DATABASE $DB_NAME ENCODING 'UTF8';"
    fi
    
    # 스키마 적용
    echo "📝 Applying schema..."
    docker exec -i fresh-postgres psql -U $DB_USER -d $DB_NAME < src/main/resources/schema.sql
    
    echo ""
    echo "✅ Database setup completed successfully!"
    echo ""
    echo "📊 Database Statistics:"
    docker exec fresh-postgres psql -U $DB_USER -d $DB_NAME -c "
        SELECT 
            schemaname,
            tablename,
            pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size
        FROM pg_tables
        WHERE schemaname = 'public'
        ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;
    "
    
    echo ""
    echo "🔗 Connection Details:"
    echo "  JDBC URL: jdbc:postgresql://$DB_HOST:$DB_PORT/$DB_NAME"
    echo "  Username: $DB_USER"
    echo "  Password: $DB_PASSWORD"
    echo ""
    echo "💡 To connect:"
    echo "  docker exec -it fresh-postgres psql -U $DB_USER -d $DB_NAME"
    
else
    echo "❌ Docker PostgreSQL container 'fresh-postgres' is not running"
    echo ""
    echo "To start PostgreSQL with Docker:"
    echo "  docker run -d \\"
    echo "    --name fresh-postgres \\"
    echo "    -e POSTGRES_PASSWORD=$DB_PASSWORD \\"
    echo "    -e POSTGRES_DB=$DB_NAME \\"
    echo "    -p $DB_PORT:5432 \\"
    echo "    postgres:15-alpine"
    exit 1
fi

