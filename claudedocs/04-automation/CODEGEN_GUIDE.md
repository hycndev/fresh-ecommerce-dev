# Playwright Codegen 사용 가이드

Playwright Codegen으로 테스트 코드를 자동 생성하고 Agent가 최적화하는 워크플로우입니다.

## 빠른 시작 (3분)

```bash
# 1. Codegen 실행
npm run codegen:opt:login

# 2. 브라우저에서 테스트 동작 수행
# 3. Inspector 닫기 (자동 저장 + 클립보드 복사)

# 4. Claude Code에서 Cmd+V
# → "tests/temp/login-gen.spec.ts 최적화해줘"
```

## NPM Scripts

### Auto-Optimize (`codegen:opt:*`) - 권장
자동 파일 저장 + 클립보드 복사 + 알림

```bash
npm run codegen:opt:login      # 로그인
npm run codegen:opt:register   # 회원가입
npm run codegen:opt:cart       # 장바구니
npm run codegen:opt:products   # 상품 목록
npm run codegen:opt:checkout   # 결제
npm run codegen:opt:mobile     # 모바일 (iPhone 13)
npm run codegen:opt:with-auth  # 인증 상태
```

### Manual (`codegen:gen:*`)
파일만 생성 (수동 최적화 요청)

```bash
npm run codegen:gen:login
npm run codegen:gen:register
# ... 동일한 패턴
```

## 워크플로우

1. **Codegen 실행**: `npm run codegen:opt:{feature}`
2. **브라우저 동작**: 테스트하고 싶은 동작 수행
3. **Inspector 닫기**: 자동으로 `tests/temp/{feature}-gen.spec.ts` 저장 + 클립보드 복사
4. **Claude 최적화**: Cmd+V로 "tests/temp/{feature}-gen.spec.ts 최적화해줘" 붙여넣기
5. **Agent 처리**: Page Object 생성 + 테스트 최적화 + 프로젝트 통합

## Agent 최적화 결과

Agent가 자동으로 수행:

1. **Page Object 생성**: `tests/page-objects/{category}/{Feature}Page.ts`
2. **테스트 최적화**: `tests/e2e/{category}/{feature}.spec.ts`
   - AAA 패턴 적용
   - 테스트 ID 부여 (TC-CATEGORY-001)
   - 우선순위 태그 추가 (@critical, @high 등)
   - 셀렉터 안정화 (data-testid 우선)
3. **프로젝트 통합**: 임시 파일 삭제

## 예제

### 로그인 테스트

```bash
# 1. 실행
npm run codegen:opt:login

# 2. 브라우저에서:
#    - 이메일 입력
#    - 비밀번호 입력
#    - 로그인 버튼 클릭

# 3. Inspector 닫기

# 4. Claude에서 최적화 요청
# "tests/temp/login-gen.spec.ts를 읽고 LoginPage Page Object를 만들고 tests/e2e/auth/login.spec.ts로 최적화해줘"
```

### 상세 최적화 요청

```
"tests/temp/cart-gen.spec.ts를 읽고 다음 작업 해줘:
1. CartPage Page Object 생성 (data-testid 우선)
2. tests/e2e/cart/cart.spec.ts 생성 (@critical 태그, TC-CART-001부터)
3. AAA 패턴 적용
4. products.fixture.ts 재사용"
```

## 트러블슈팅

- **파일 미생성**: Inspector에서 저장 확인, `tests/temp/` 디렉토리 확인
- **클립보드 안됨**: 수동 복사 "tests/temp/{feature}-gen.spec.ts 최적화해줘"
- **스크립트 권한**: `chmod +x scripts/*.sh`

## Before vs After

**Before**: Codegen 실행 → 코드 복사 → 파일 생성 → 붙여넣기 → 최적화 요청 (~5분)

**After**: `npm run codegen:opt:login` → Inspector 닫기 → Cmd+V (~1분)

---

**결과**: 작업 시간 80% 단축

