# Fresh - 신선한 식재료 이커머스 플랫폼

Fresh는 마켓컬리와 유사한 신선식품 중심의 온라인 쇼핑몰 플랫폼입니다.
새벽배송 서비스를 제공하며, 로그인, 결제, 주문 등 기본적인 이커머스 기능을 갖추고 있습니다.

## 🎯 주요 기능

### ✅ 구현 완료 (Phase 1 - MVP)

#### Frontend
- **홈페이지**: 히어로 배너, 특가 상품, 카테고리별 쇼핑
- **상품 관리**:
  - 상품 목록 페이지 (카테고리, 가격 필터링)
  - 상품 상세 페이지 (수량 선택, 리뷰)
- **인증 시스템**:
  - 로그인 (이메일/비밀번호, 소셜 로그인 UI)
  - 회원가입 (이메일 인증, 약관 동의)
- **장바구니**: 수량 조절, 상품 삭제, 가격 계산
- **주문/결제**: 배송지 선택, 배송 일정, 결제 수단 선택

#### Backend API
- **인증 API**:
  - 회원가입 (`POST /api/auth/register`)
  - 로그인 (`POST /api/auth/login`)
  - 토큰 갱신 (`POST /api/auth/refresh`)
  - 로그아웃 (`POST /api/auth/logout`)
- **장바구니 API**:
  - 장바구니 조회 (`GET /api/cart`)
  - 상품 추가 (`POST /api/cart/items`)
  - 상품 수량 수정 (`PUT /api/cart/items/{productId}`)
  - 상품 삭제 (`DELETE /api/cart/items/{productId}`)
- **JWT 기반 인증**: Access Token (15분) + Refresh Token (7일)
- **Spring Security** 통합

#### E2E 테스트
- **Playwright** 기반 E2E 테스트 스위트
- Page Object 패턴 적용
- 테스트 커버리지: 인증, 상품, 장바구니, 주문 플로우
- Codegen 도구를 통한 빠른 테스트 작성

### 📝 향후 구현 예정

**Phase 2 - 핵심 기능**:
- 상품 관리 API (CRUD)
- 주문 관리 API
- 실제 결제 연동 (Toss Payments)
- 상품 리뷰 및 평점 시스템
- 쿠폰/프로모션 시스템
- 주문 내역 및 배송 추적

**Phase 3 - 고도화**:
- 모바일 앱 (React Native)
- 관리자 대시보드
- 실시간 재고 관리
- 추천 시스템

## 🛠️ 기술 스택

### Frontend
- **Framework**: Next.js 15.5.4 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS 3.4
- **State Management**: Zustand
- **Icons**: Lucide React
- **HTTP Client**: Axios
- **Font**: Inter (Google Fonts)

### Backend
- **Runtime**: Java 17
- **Framework**: Spring Boot 3.2.0
- **Build Tool**: Gradle
- **Security**: Spring Security + JWT
- **ORM**: Spring Data JPA
- **Database**: 
  - H2 (개발용, 인메모리)
  - PostgreSQL 15+ (프로덕션)
- **Testing**: JUnit 5, JaCoCo (코드 커버리지)

### Testing
- **E2E Framework**: Playwright
- **Test Pattern**: Page Object Model
- **Data Generation**: Faker.js
- **Coverage**: JaCoCo (백엔드)

### 문서
- **문서 사이트**: 독립 Next.js 프로젝트 (`fresh-docs`)
- **마크다운**: `claudedocs/` 디렉토리

## 📁 프로젝트 구조

```
fresh-ecommerce/
├── apps/
│   ├── web/                    # Next.js 웹 애플리케이션
│   │   ├── src/
│   │   │   ├── app/            # Next.js App Router
│   │   │   │   ├── (auth)/    # 인증 페이지 (로그인, 회원가입)
│   │   │   │   ├── products/  # 상품 목록 및 상세
│   │   │   │   ├── cart/      # 장바구니
│   │   │   │   └── checkout/  # 주문/결제
│   │   │   ├── components/
│   │   │   │   └── layout/   # Header, Footer
│   │   │   ├── lib/
│   │   │   │   └── api.ts     # API 클라이언트
│   │   │   └── store/
│   │   │       ├── authStore.ts
│   │   │       └── cartStore.ts
│   │   ├── tests/             # E2E 테스트
│   │   │   ├── e2e/           # 테스트 시나리오
│   │   │   ├── page-objects/  # Page Object 패턴
│   │   │   ├── fixtures/      # 테스트 데이터
│   │   │   └── utils/         # 테스트 유틸리티
│   │   └── package.json
│   └── api/                    # Spring Boot 백엔드 API
│       ├── src/
│       │   ├── main/java/com/fresh/ecommerce/
│       │   │   ├── controller/ # REST 컨트롤러
│       │   │   ├── service/    # 비즈니스 로직
│       │   │   ├── repository/ # JPA Repository
│       │   │   ├── entity/    # JPA 엔티티
│       │   │   ├── dto/       # Data Transfer Objects
│       │   │   ├── config/    # 설정 클래스
│       │   │   └── security/  # 보안 관련
│       │   └── resources/
│       │       ├── application.yml
│       │       ├── schema.sql # 데이터베이스 스키마
│       │       ├── init-db.sql
│       │       └── sample-data.sql
│       ├── build.gradle
│       └── database-setup.sh  # 데이터베이스 설정 스크립트
├── claudedocs/                 # 문서 디렉토리
│   ├── 01-strategy/           # 전략 및 계획
│   ├── 02-guides/             # 가이드 및 베스트 프랙티스
│   ├── 03-data-management/   # 테스트 데이터 관리
│   ├── 04-automation/         # 자동화 및 워크플로우
│   └── 05-cicd/               # CI/CD 통합
└── README.md
```

## 🚀 시작하기

### 필수 요구사항

- **Node.js** 20 이상
- **Java** 17 이상
- **npm** 또는 **yarn**
- **Gradle** 7.5 이상 (또는 Gradle Wrapper 사용)

### Frontend 실행

1. **의존성 설치**:
   ```bash
   cd apps/web
   npm install
   ```

2. **개발 서버 실행**:
   ```bash
   npm run dev
   ```
   서버는 `http://localhost:3000`에서 실행됩니다.

### Backend 실행

1. **데이터베이스 설정** (PostgreSQL 사용 시):
   ```bash
   cd apps/api
   chmod +x database-setup.sh
   ./database-setup.sh
   ```
   또는 H2 인메모리 데이터베이스를 사용하려면 `application.yml`에서 설정 확인

2. **Gradle Wrapper로 실행**:
   ```bash
   cd apps/api
   ./gradlew bootRun
   ```
   서버는 `http://localhost:8080/api`에서 실행됩니다.

3. **H2 Console 접속** (개발용):
   - URL: `http://localhost:8080/api/h2-console`
   - JDBC URL: `jdbc:h2:mem:freshdb`
   - Username: `sa`
   - Password: (비어있음)

### E2E 테스트 실행

```bash
cd apps/web

# Playwright 브라우저 설치 (최초 1회)
npx playwright install --with-deps

# 테스트 실행
npm run test:e2e:ui        # UI 모드 (권장)
npm run test:e2e:critical  # Critical 테스트만
npm run test:e2e           # 전체 테스트
npm run test:e2e:report    # 리포트 확인
```

### 사용 가능한 스크립트

#### Frontend (apps/web)

```bash
npm run dev              # 개발 서버 시작 (Turbopack)
npm run build            # 프로덕션 빌드
npm run start            # 프로덕션 서버 시작
npm run lint             # ESLint 실행
npm run test:e2e         # E2E 테스트 실행
npm run test:e2e:ui      # E2E 테스트 UI 모드
npm run codegen          # Playwright Codegen 시작
```

#### Backend (apps/api)

```bash
./gradlew bootRun        # 애플리케이션 실행
./gradlew build          # 빌드
./gradlew test           # 테스트 실행
./gradlew jacocoTestReport # 코드 커버리지 리포트 생성
```

## 📄 주요 페이지 및 API

### Frontend 페이지

| 페이지 | 경로 | 설명 |
|--------|------|------|
| 홈 | `/` | 메인 페이지, 특가 상품, 카테고리 |
| 상품 목록 | `/products` | 전체 상품, 필터링 및 정렬 |
| 상품 상세 | `/products/[id]` | 상품 정보, 수량 선택, 장바구니 담기 |
| 로그인 | `/login` | 이메일/소셜 로그인 |
| 회원가입 | `/register` | 회원가입 폼 |
| 장바구니 | `/cart` | 장바구니 상품 관리 |
| 주문/결제 | `/checkout` | 배송지, 배송 일정, 결제 수단 선택 |

### Backend API

#### 인증 API

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | 회원가입 | No |
| POST | `/api/auth/login` | 로그인 | No |
| POST | `/api/auth/refresh` | 토큰 갱신 | No |
| POST | `/api/auth/logout` | 로그아웃 | No |

#### 장바구니 API

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/cart` | 장바구니 조회 | Yes |
| POST | `/api/cart/items` | 상품 추가 | Yes |
| PUT | `/api/cart/items/{productId}` | 수량 수정 | Yes |
| DELETE | `/api/cart/items/{productId}` | 상품 삭제 | Yes |

## 🎨 디자인 시스템

### 브랜드 컬러

- **Primary (Green)**: `#16a34a` - 신선함을 상징하는 그린
- **Secondary (Cyan)**: `#06b6d4` - 깨끗함과 신뢰감
- **Accent (Orange)**: `#f59e0b` - 할인 및 강조

### 주요 컴포넌트

- `btn-primary`: 주요 액션 버튼 (녹색 배경)
- `btn-secondary`: 보조 액션 버튼 (흰색 배경)
- `input-field`: 표준 입력 필드

## 📱 반응형 디자인

- **Mobile**: < 768px
- **Tablet**: 768px - 1024px
- **Desktop**: > 1024px

모든 페이지는 모바일 우선(Mobile-First) 방식으로 디자인되었습니다.

## 🔐 보안 고려사항

### 구현 완료
- JWT 기반 인증 (Access Token + Refresh Token)
- Spring Security 통합
- 비밀번호 암호화 (BCrypt)
- SQL Injection 방어 (JPA/Hibernate)
- CORS 설정

### 향후 필요 사항
- HTTPS 필수 적용
- XSS 방어 (입력값 sanitization)
- CSRF 토큰
- Rate Limiting
- API 문서화 (Swagger/OpenAPI)

## 📚 문서

프로젝트 관련 문서는 별도의 문서 사이트에서 확인할 수 있습니다:

- **문서 사이트**: `../fresh-docs` (별도 프로젝트)
- **문서 소스**: `claudedocs/` 디렉토리
  - E2E 테스트 전략 및 가이드
  - Page Object 패턴 가이드
  - 데이터 관리 가이드
  - CI/CD 통합 가이드

## 📦 배포

### Frontend (Vercel 추천)

```bash
cd apps/web
npm install -g vercel
vercel
```

### Backend (Docker)

```bash
cd apps/api
docker build -t fresh-api .
docker run -p 8080:8080 fresh-api
```

## 🧪 테스트 커버리지

- **백엔드**: JaCoCo를 통한 코드 커버리지 측정
  ```bash
  cd apps/api
  ./gradlew jacocoTestReport
  # 리포트: build/reports/jacoco/test/html/index.html
  ```
- **프론트엔드**: Playwright E2E 테스트
  - 인증 플로우
  - 상품 탐색 및 장바구니
  - 주문 완료 플로우

## 🤝 기여하기

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 라이선스

This project is licensed under the MIT License.

## 👥 개발팀

- **기획/디자인**: Fresh Team
- **프론트엔드**: Fresh Dev Team
- **백엔드**: Fresh API Team

## 📞 문의

- Email: help@fresh.com
- Website: https://fresh.com

---

**© 2024 Fresh Corp. All rights reserved.**
