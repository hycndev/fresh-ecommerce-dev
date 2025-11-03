# 테스트 모듈 사용 가이드

Playwright E2E 테스트 프레임워크 핵심 사용법입니다.

## 디렉토리 구조

```
tests/
├── e2e/              # 테스트 시나리오
├── page-objects/     # Page Object 패턴
│   └── BasePage.ts   # 공통 기반 클래스
├── fixtures/         # 테스트 데이터
│   ├── users.fixture.ts
│   ├── products.fixture.ts
│   └── data-generator.ts
└── playwright.config.ts
```

## BasePage 주요 메서드

### 네비게이션
```typescript
await basePage.goto('/products');
await basePage.waitForUrl('/cart');
```

### 요소 상호작용
```typescript
// 클릭
await basePage.clickElement('[data-testid="button"]');
await basePage.clickByRole('button', { name: '로그인' });

// 입력
await basePage.fillInput('[data-testid="email"]', 'test@fresh.com');

// 선택
await basePage.check('[data-testid="agree"]');
```

### 대기
```typescript
await basePage.waitForElement('[data-testid="product"]');
await basePage.waitForNetworkIdle();
await basePage.waitForResponse('/api/products');
```

### 데이터 추출
```typescript
const text = await basePage.getText('[data-testid="price"]');
const value = await basePage.getValue('[data-testid="quantity"]');
const count = await basePage.getCount('[data-testid="items"]');
```

## Fixtures 사용

### 고정 데이터
```typescript
import { testUsers, testProducts } from '@/fixtures/users.fixture';

const user = testUsers.validUser;
const product = testProducts.normalProduct;
```

### 동적 데이터
```typescript
import { generateRandomUser, generateUniqueEmail } from '@/fixtures/data-generator';

const user = generateRandomUser('CUSTOMER');
const email = generateUniqueEmail('test');
```

## 테스트 실행

```bash
# 전체 테스트
npm run test:e2e

# Critical만
npm run test:e2e:critical

# UI 모드 (권장)
npm run test:e2e:ui

# 특정 파일
npx playwright test login.spec.ts
```

## 테스트 작성 예제

```typescript
import { test, expect } from '@playwright/test';
import { LoginPage } from '@/page-objects/auth/LoginPage';
import { testUsers } from '@/fixtures/users.fixture';

test('로그인 성공 @critical', async ({ page }) => {
  const loginPage = new LoginPage(page);
  
  await loginPage.navigate();
  await loginPage.login(
    testUsers.validUser.email,
    testUsers.validUser.password
  );
  
  expect(await loginPage.isLoggedIn()).toBe(true);
});
```

## 주요 설정

`playwright.config.ts`:
- 타임아웃: 30초 (테스트), 5초 (expect)
- 병렬 실행: `workers: 4` (로컬), `workers: 2` (CI)
- 재시도: `retries: 2` (CI에서만)

## 베스트 프랙티스

- ✅ `data-testid` 우선 사용
- ✅ 명시적 대기 (`waitForElement`, `waitForResponse`)
- ❌ `waitForTimeout` 절대 사용 금지
- ✅ Page Object 패턴 준수
- ✅ 독립적 테스트 작성

자세한 내용은 [PAGE_OBJECT_GUIDE.md](./PAGE_OBJECT_GUIDE.md)와 [PLAYWRIGHT_BEST_PRACTICES.md](./PLAYWRIGHT_BEST_PRACTICES.md) 참조
