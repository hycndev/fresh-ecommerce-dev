# Fresh - 신선한 식재료 이커머스 플랫폼

Fresh는 마켓컬리와 유사한 신선식품 중심의 온라인 쇼핑몰 플랫폼입니다.
새벽배송 서비스를 제공하며, 로그인, 결제, 주문 등 기본적인 이커머스 기능을 갖추고 있습니다.

## 🎯 주요 기능

### ✅ 구현 완료 (Phase 1 - MVP)

- **홈페이지**: 히어로 배너, 특가 상품, 카테고리별 쇼핑
- **상품 관리**:
  - 상품 목록 페이지 (카테고리, 가격 필터링)
  - 상품 상세 페이지 (수량 선택, 리뷰)
- **인증 시스템**:
  - 로그인 (이메일/비밀번호, 소셜 로그인 UI)
  - 회원가입 (이메일 인증, 약관 동의)
- **장바구니**: 수량 조절, 상품 삭제, 가격 계산
- **주문/결제**: 배송지 선택, 배송 일정, 결제 수단 선택

### 📝 향후 구현 예정

**Phase 2 - 핵심 기능**:
- 백엔드 API 연동 (Node.js + Express + Prisma + PostgreSQL)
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
- **Framework**: Next.js 15 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **Icons**: Lucide React
- **Font**: Inter (Google Fonts)

### Backend (예정)
- **Runtime**: Node.js 20+
- **Framework**: Express.js
- **ORM**: Prisma
- **Database**: PostgreSQL 15+
- **Cache**: Redis 7+
- **File Storage**: AWS S3

### 결제 (예정)
- Toss Payments
- Kakao Pay
- Naver Pay

## 📁 프로젝트 구조

```
fresh-ecommerce/
├── apps/
│   └── web/                  # Next.js 웹 애플리케이션
│       ├── src/
│       │   ├── app/          # Next.js App Router
│       │   │   ├── (auth)/  # 인증 페이지 (로그인, 회원가입)
│       │   │   ├── products/ # 상품 목록 및 상세
│       │   │   ├── cart/     # 장바구니
│       │   │   └── checkout/ # 주문/결제
│       │   └── components/
│       │       └── layout/   # Header, Footer
│       ├── public/
│       └── package.json
└── README.md
```

## 🚀 시작하기

### 필수 요구사항

- Node.js 20 이상
- npm 또는 yarn

### 설치 및 실행

1. **의존성 설치**:
   ```bash
   cd apps/web
   npm install
   ```

2. **개발 서버 실행**:
   ```bash
   npm run dev
   ```

3. **브라우저에서 확인**:
   ```
   http://localhost:3000
   ```

### 사용 가능한 스크립트

```bash
npm run dev      # 개발 서버 시작 (Turbopack)
npm run build    # 프로덕션 빌드
npm run start    # 프로덕션 서버 시작
npm run lint     # ESLint 실행
```

## 📄 주요 페이지

| 페이지 | 경로 | 설명 |
|--------|------|------|
| 홈 | `/` | 메인 페이지, 특가 상품, 카테고리 |
| 상품 목록 | `/products` | 전체 상품, 필터링 및 정렬 |
| 상품 상세 | `/products/[id]` | 상품 정보, 수량 선택, 장바구니 담기 |
| 로그인 | `/login` | 이메일/소셜 로그인 |
| 회원가입 | `/register` | 회원가입 폼 |
| 장바구니 | `/cart` | 장바구니 상품 관리 |
| 주문/결제 | `/checkout` | 배송지, 배송 일정, 결제 수단 선택 |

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

현재는 프론트엔드만 구현된 상태이며, 실제 프로덕션 환경에서는 다음 사항이 필요합니다:

- JWT 기반 인증 (Access Token + Refresh Token)
- HTTPS 필수 적용
- 비밀번호 암호화 (bcrypt)
- SQL Injection 방어 (Prisma ORM)
- XSS 방어 (입력값 sanitization)
- CSRF 토큰
- Rate Limiting

## 📦 배포 (예정)

### Vercel 배포 (추천)

```bash
npm install -g vercel
vercel
```

### Docker 배포

```bash
docker build -t fresh-web .
docker run -p 3000:3000 fresh-web
```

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
- **백엔드**: (예정)

## 📞 문의

- Email: help@fresh.com
- Website: https://fresh.com

---

**© 2024 Fresh Corp. All rights reserved.**
