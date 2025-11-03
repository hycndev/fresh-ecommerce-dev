# Playwright 베스트 프랙티스

테스트 안정성과 유지보수성을 위한 핵심 가이드입니다.

## 셀렉터 전략

### 우선순위

1. **data-testid** (최우선)
   ```typescript
   '[data-testid="login-button"]'
   ```

2. **Role + Name** (접근성 권장)
   ```typescript
   page.getByRole('button', { name: '로그인' })
   ```

3. **ARIA 속성**
   ```typescript
   'button[aria-label="장바구니"]'
   ```

4. **Visible Text** (신중하게)
   ```typescript
   page.getByText('로그인')
   ```

### ❌ 피해야 할 셀렉터

```typescript
'.btn-primary'              // CSS 클래스
'#login'                    // ID
'div > button:nth-child(2)' // nth-child
'//div[3]/button[1]'        // XPath
```

## 안정적인 대기 처리

### ✅ 명시적 대기

```typescript
// 요소 표시 대기
await page.waitForSelector('[data-testid="product-list"]', {
  state: 'visible',
  timeout: 5000
});

// 네트워크 안정화
await page.waitForLoadState('networkidle');

// API 응답 대기
await page.waitForResponse(response =>
  response.url().includes('/api/products') && response.status() === 200
);
```

### ❌ 고정 대기 (절대 사용 금지)

```typescript
await page.waitForTimeout(3000);  // ❌ Flaky의 주범!
```

## Flaky Test 방지

### 주요 원인 및 해결

1. **타이밍 이슈**: 명시적 대기 사용
2. **네트워크 지연**: `waitForResponse` 사용
3. **애니메이션**: 애니메이션 비활성화 또는 완료 대기
4. **요소 겹침**: 자동으로 처리되므로 `force: true` 피하기
5. **병렬 실행 충돌**: 고유 데이터 사용

### 재시도 설정

```typescript
// playwright.config.ts
export default defineConfig({
  retries: process.env.CI ? 2 : 0,  // CI에서만 재시도
  timeout: 30000,
});
```

## 성능 최적화

### 병렬 실행
```typescript
// playwright.config.ts
fullyParallel: true,
workers: process.env.CI ? 2 : 4,
```

### 캐싱
```typescript
// GitHub Actions
- uses: actions/cache@v3
  with:
    path: ~/.cache/ms-playwright
    key: playwright-${{ hashFiles('**/package-lock.json') }}
```

### 스크린샷/비디오 최적화
```typescript
use: {
  screenshot: 'only-on-failure',
  video: 'retain-on-failure',
  trace: 'on-first-retry',
}
```

## 에러 처리

### 명확한 에러 메시지
```typescript
try {
  await page.click('[data-testid="button"]', { timeout: 5000 });
} catch (error) {
  throw new Error(`Failed to click button: ${error.message}`);
}
```

## 디버깅

### UI Mode (권장)
```bash
npm run test:e2e:ui
```

### Debug Mode
```bash
npm run test:e2e:debug
```

### Trace Viewer
```bash
npx playwright show-trace trace.zip
```

## 코드 품질 체크리스트

- [ ] `waitForTimeout` 사용 금지
- [ ] `{ force: true }` 사용 금지
- [ ] data-testid 우선 사용
- [ ] 명시적 대기 사용
- [ ] Page Object 패턴 준수
- [ ] Assertion은 테스트 파일에만
