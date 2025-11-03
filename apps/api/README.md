# Fresh E-commerce API (Spring Boot)

Spring Boot 기반 Fresh 이커머스 플랫폼 백엔드 API

## 기술 스택

- Java 17
- Spring Boot 3.2.0
- Spring Security + JWT
- Spring Data JPA
- H2 Database (개발용)
- PostgreSQL (프로덕션 준비)
- Maven

## 빌드 및 실행

### Maven이 설치되어 있는 경우

```bash
# 빌드
mvn clean install

# 실행
mvn spring-boot:run
```

### Maven이 없는 경우 (Maven Wrapper 사용)

```bash
# Unix/Mac
./mvnw clean install
./mvnw spring-boot:run

# Windows
mvnw.cmd clean install
mvnw.cmd spring-boot:run
```

서버는 `http://localhost:8080/api`에서 실행됩니다.

## API 엔드포인트

### 인증 (Authentication)

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | 회원가입 | No |
| POST | `/api/auth/login` | 로그인 | No |
| POST | `/api/auth/refresh` | 토큰 갱신 | No |
| POST | `/api/auth/logout` | 로그아웃 | No |
| GET | `/api/auth/test` | API 테스트 | No |

### 회원가입 요청

```json
POST /api/auth/register
Content-Type: application/json

{
  "name": "홍길동",
  "email": "user@example.com",
  "password": "SecurePass123!",
  "phone": "010-1234-5678"
}
```

### 로그인 요청

```json
POST /api/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "SecurePass123!"
}
```

### 응답 형식

```json
{
  "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "tokenType": "Bearer",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "홍길동",
    "phone": "010-1234-5678",
    "role": "CUSTOMER"
  }
}
```

## 데이터베이스

### H2 Console (개발용)

- URL: `http://localhost:8080/api/h2-console`
- JDBC URL: `jdbc:h2:mem:freshdb`
- Username: `sa`
- Password: (비어있음)

### PostgreSQL 설정 (프로덕션)

`application.yml` 파일에서 다음과 같이 변경:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/fresh_db
    driver-class-name: org.postgresql.Driver
    username: your_username
    password: your_password
  jpa:
    database-platform: org.hibernate.dialect.PostgreSQLDialect
```

## 보안 설정

### JWT 설정

- Access Token: 15분 유효
- Refresh Token: 7일 유효
- Secret Key: application.yml에서 설정

⚠️ **프로덕션 환경에서는 반드시 강력한 Secret Key로 변경하세요!**

### CORS 설정

기본적으로 다음 오리진 허용:
- `http://localhost:3000`
- `http://localhost:3001`

## 테스트

```bash
# 모든 테스트 실행
mvn test

# API 테스트 (curl)
curl http://localhost:8080/api/auth/test
```

## 프로젝트 구조

```
src/main/java/com/fresh/ecommerce/
├── FreshEcommerceApplication.java  # Main 클래스
├── config/                         # 설정 클래스
│   ├── SecurityConfig.java
│   ├── CorsConfig.java
│   └── GlobalExceptionHandler.java
├── controller/                     # REST 컨트롤러
│   └── AuthController.java
├── dto/                           # Data Transfer Objects
│   ├── AuthRequest.java
│   ├── RegisterRequest.java
│   └── AuthResponse.java
├── entity/                        # JPA 엔티티
│   └── User.java
├── repository/                    # JPA Repository
│   └── UserRepository.java
├── security/                      # 보안 관련
│   ├── JwtUtil.java
│   ├── JwtAuthenticationFilter.java
│   └── CustomUserDetailsService.java
└── service/                       # 비즈니스 로직
    └── AuthService.java
```

## 다음 단계

- [ ] 상품 관리 API 구현
- [ ] 주문 관리 API 구현
- [ ] 결제 API 통합
- [ ] 프론트엔드 연동
- [ ] 테스트 코드 작성
- [ ] API 문서화 (Swagger)

## 문제 해결

### Maven 빌드 오류

```bash
# Maven 래퍼 실행 권한 부여
chmod +x mvnw
```

### 포트 충돌

`application.yml`에서 포트 변경:

```yaml
server:
  port: 8081
```

## 라이선스

MIT License
