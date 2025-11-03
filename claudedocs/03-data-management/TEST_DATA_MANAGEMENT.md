# 테스트 데이터 관리 전략

테스트 데이터 관리 원칙 및 방법입니다.

## 핵심 원칙

| 원칙 | 설명 |
|------|------|
| **Immutable** | 고정 사용자 계정 등 변경 불가능한 상수 |
| **Isolated** | 테스트 간 격리 (고유 이메일 생성) |
| **Deterministic** | 예측 가능한 결과 (고정 seed) |
| **Minimal** | 필수 필드만 포함 |

## 데이터 유형

### Static Data (정적 데이터)
고정 테스트 계정 및 샘플 데이터

```typescript
// fixtures/users.fixture.ts
export const testUsers = {
  validUser: {
    email: 'test@fresh.com',
    password: 'Password123!',
    name: '테스트유저'
  }
} as const;
```

### Dynamic Data (동적 데이터)
실행 시 생성, 충돌 방지

```typescript
// fixtures/data-generator.ts
import { faker } from '@faker-js/faker';

export function generateUser() {
  return {
    email: `test_${Date.now()}@fresh.com`,
    password: generateSecurePassword(),
    name: faker.person.fullName(),
    phone: generateKoreanPhone()
  };
}

export function generateOrderId(): string {
  const date = new Date().toISOString().slice(0, 10).replace(/-/g, '');
  return `ORD-${date}-${faker.string.numeric(3)}`;
}
```

### Test Fixtures (Playwright Fixtures)
재사용 가능한 테스트 상태

```typescript
// fixtures/auth.fixture.ts
export const test = base.extend<AuthFixtures>({
  authenticatedPage: async ({ page }, use) => {
    // 로그인 상태로 페이지 준비
    await login(page);
    await use(page);
    // Cleanup
  },
});
```

## Fixtures 구조

```
tests/fixtures/
├── users.fixture.ts      # 사용자 데이터
├── products.fixture.ts    # 상품 데이터
├── addresses.fixture.ts   # 배송지 데이터
└── data-generator.ts      # 동적 데이터 생성기
```

## 환경별 데이터 관리

```typescript
// tests/config/env.config.ts
const configs = {
  local: {
    baseURL: 'http://localhost:3000',
    testUsers: { email: 'test@fresh.com', password: 'Password123!' }
  },
  staging: {
    baseURL: 'https://staging.fresh.com',
    testUsers: { email: process.env.STAGING_EMAIL, ... }
  }
};

export function getEnvConfig() {
  const env = process.env.TEST_ENV || 'local';
  return configs[env];
}
```

## 데이터 격리 전략

### 테스트 간 격리
```typescript
// 고유 데이터 생성
test('register user A', async ({ page }) => {
  const user = generateRandomUser();  // 고유 이메일
  // ...
});

test('register user B', async ({ page }) => {
  const user = generateRandomUser();  // 다른 고유 이메일
  // ...
});
```

### 병렬 실행 격리
```typescript
// playwright.config.ts
fullyParallel: true,
workers: 4,
use: {
  storageState: undefined,  // 상태 공유 안 함
}
```

## 사용 예시

```typescript
// 고정 데이터
import { testUsers } from '@/fixtures/users.fixture';
const user = testUsers.validUser;

// 동적 데이터
import { generateRandomUser } from '@/fixtures/data-generator';
const newUser = generateRandomUser();

// 환경별 설정
import { getEnvConfig } from '@/config/env.config';
const config = getEnvConfig();
await page.goto(config.baseURL);
```
