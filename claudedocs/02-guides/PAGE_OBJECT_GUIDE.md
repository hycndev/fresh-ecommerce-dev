# Page Object 패턴 가이드

웹 페이지의 UI 요소와 인터랙션을 클래스로 캡슐화하는 디자인 패턴입니다.

## 핵심 개념

```
Page Object = UI 요소 (Selectors) + 사용자 액션 (Methods)
```

## 장점

1. **유지보수성**: UI 변경 시 한 곳만 수정
2. **재사용성**: 여러 테스트에서 동일 로직 재사용
3. **가독성**: 비즈니스 로직에 집중
4. **타입 안정성**: TypeScript 컴파일 타임 오류 감지

## 기본 구조

### 디렉토리 구조
```
tests/page-objects/
├── BasePage.ts          # 공통 기반 클래스
├── auth/
│   ├── LoginPage.ts
│   └── RegisterPage.ts
└── products/
    └── ProductListPage.ts
```

### 클래스 구조
```typescript
export class LoginPage extends BasePage {
  // 1. Selectors (private)
  private readonly emailInput = '[data-testid="email-input"]';
  private readonly passwordInput = '[data-testid="password-input"]';
  private readonly submitButton = '[data-testid="login-button"]';

  // 2. Constructor
  constructor(page: Page) {
    super(page);
  }

  // 3. Actions (public)
  async login(email: string, password: string) {
    await this.fillInput(this.emailInput, email);
    await this.fillInput(this.passwordInput, password);
    await this.clickElement(this.submitButton);
  }

  // 4. Getters (public)
  async getErrorMessage(): Promise<string> {
    return await this.getText('[data-testid="error-message"]');
  }
}
```

## 작성 원칙

1. **단일 책임**: 한 페이지 객체는 하나의 페이지만 담당
2. **캡슐화**: Selectors는 private, Actions는 public
3. **추상화**: 구현 세부사항 숨기기
4. **Assertion 분리**: Page Object는 데이터만 반환, assertion은 테스트에서

## 구현 예시

### LoginPage
```typescript
export class LoginPage extends BasePage {
  private readonly emailInput = '[data-testid="email-input"]';
  private readonly passwordInput = '[data-testid="password-input"]';
  private readonly submitButton = '[data-testid="login-button"]';

  async navigate() {
    await this.goto('/login');
  }

  async login(email: string, password: string) {
    await this.fillInput(this.emailInput, email);
    await this.fillInput(this.passwordInput, password);
    await this.clickElement(this.submitButton);
  }

  async getErrorMessage(): Promise<string> {
    return await this.getText('[data-testid="error-message"]');
  }
}
```

### 사용 예시
```typescript
test('로그인 성공', async ({ page }) => {
  const loginPage = new LoginPage(page);
  await loginPage.navigate();
  await loginPage.login('test@fresh.com', 'Password123!');

  // Assertion은 테스트에서
  expect(page.url()).toContain('/');
  expect(await loginPage.isLoggedIn()).toBe(true);
});
```

## 안티 패턴

### ❌ Page Object에 Assertion 포함
```typescript
// Bad
async verifyLogin() {
  expect(this.page.url()).toBe('/');  // ❌
}

// Good
getCurrentUrl(): string {
  return this.page.url();  // ✅ 데이터만 반환
}
```

### ❌ 너무 많은 책임
```typescript
// Bad: 여러 페이지 기능 혼재
class EcommercePage {
  async login() { }
  async searchProducts() { }
  async addToCart() { }
}
```

### ❌ 하드코딩된 셀렉터
```typescript
// Bad
async clickLogin() {
  await this.page.click('#login-btn');  // 반복 사용
}

// Good
private readonly loginButton = '#login-btn';
async clickLogin() {
  await this.clickElement(this.loginButton);
}
```

## 체크리스트

- [ ] BasePage 상속
- [ ] Selectors는 private
- [ ] Actions는 public
- [ ] Assertion 없음
- [ ] 명확한 메서드 이름
- [ ] 타입 정의
