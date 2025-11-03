# E2E 테스트 시나리오 명세

25개 핵심 시나리오 목록입니다.

## 시나리오 작성 원칙

**Given-When-Then 패턴**:
- **Given**: 테스트 시작 전 상태
- **When**: 사용자가 수행하는 액션
- **Then**: 기대되는 결과

**우선순위**:
- **P0**: Critical - 실패 시 배포 차단
- **P1**: High - 실패 시 경고
- **P2**: Medium - 실패 시 모니터링
- **P3**: Low - Nice-to-have

## 인증 플로우 (7개)

| ID | 시나리오 | 우선순위 | 시간 |
|----|----------|----------|------|
| TC-AUTH-001 | 정상 로그인 | P0 | ~5초 |
| TC-AUTH-002 | 잘못된 비밀번호 로그인 | P1 | ~3초 |
| TC-AUTH-003 | 회원가입 완료 | P0 | ~8초 |
| TC-AUTH-004 | 중복 이메일 회원가입 | P1 | ~4초 |
| TC-AUTH-005 | 로그아웃 | P0 | ~3초 |
| TC-AUTH-006 | 세션 유지 | P1 | ~30초 |
| TC-AUTH-007 | 비밀번호 찾기 | P2 | ~40초 |

## 상품 관리 (7개)

| ID | 시나리오 | 우선순위 | 시간 |
|----|----------|----------|------|
| TC-PRODUCT-001 | 상품 목록 조회 | P0 | ~5초 |
| TC-PRODUCT-002 | 카테고리 필터링 | P1 | ~5초 |
| TC-PRODUCT-003 | 가격 범위 필터 | P1 | ~5초 |
| TC-PRODUCT-004 | 상품 검색 | P1 | ~6초 |
| TC-PRODUCT-005 | 상품 상세 조회 | P0 | ~4초 |
| TC-PRODUCT-006 | 상품 리뷰 조회 | P2 | ~5초 |
| TC-PRODUCT-007 | 상품 정렬 | P3 | ~5초 |

## 장바구니 (4개)

| ID | 시나리오 | 우선순위 | 시간 |
|----|----------|----------|------|
| TC-CART-001 | 장바구니 추가 | P0 | ~6초 |
| TC-CART-002 | 수량 변경 | P1 | ~4초 |
| TC-CART-003 | 상품 삭제 | P1 | ~3초 |
| TC-CART-004 | 비회원 장바구니 | P2 | ~6초 |

## 주문/결제 (3개)

| ID | 시나리오 | 우선순위 | 시간 |
|----|----------|----------|------|
| TC-CHECKOUT-001 | 주문 완료 (전체 플로우) | P0 | ~20초 |
| TC-CHECKOUT-002 | 배송지 유효성 검증 | P1 | ~5초 |
| TC-CHECKOUT-003 | 배송 일정 선택 | P2 | ~4초 |

## UI/UX 검증 (4개)

| ID | 시나리오 | 우선순위 | 시간 |
|----|----------|----------|------|
| TC-UI-001 | 반응형 디자인 (Mobile) | P2 | ~8초 |
| TC-UI-002 | 반응형 디자인 (Tablet) | P2 | ~8초 |
| TC-UI-003 | 키보드 네비게이션 | P3 | ~10초 |
| TC-UI-004 | ARIA 속성 검증 | P3 | ~5초 |

## 사용자 여정 (2개)

| ID | 시나리오 | 우선순위 | 시간 |
|----|----------|----------|------|
| TC-JOURNEY-001 | 전체 구매 여정 (신규 회원) | P0 | ~45초 |
| TC-JOURNEY-002 | 재방문 사용자 구매 여정 | P1 | ~25초 |

## 실행 순서

### Phase 1: Critical Path (P0)
1. TC-AUTH-001, TC-AUTH-003, TC-AUTH-005
2. TC-PRODUCT-001, TC-PRODUCT-005
3. TC-CART-001
4. TC-CHECKOUT-001
5. TC-JOURNEY-001

**총 실행 시간**: ~51초 (병렬 시 ~15초)

### Phase 2: Main Features (P1)
- 나머지 P1 시나리오들

### Phase 3: Additional (P2, P3)
- 부가 기능 시나리오들

## 테스트 데이터

```typescript
// 고정 계정
testUsers.validUser = {
  email: 'test@fresh.com',
  password: 'Password123!'
}

// 동적 데이터
generateUniqueEmail('test') // 고유 이메일 생성
generateRandomUser('CUSTOMER') // 랜덤 사용자
```

자세한 테스트 데이터는 [TEST_DATA_MANAGEMENT.md](../03-data-management/TEST_DATA_MANAGEMENT.md) 참조
