# E2E 테스트 전략

Fresh E-Commerce 플랫폼의 E2E 테스트 전략입니다.

## 목표

1. **핵심 사용자 플로우 자동화**: 로그인 → 상품 탐색 → 장바구니 → 주문/결제
2. **배포 전 회귀 테스트**: PR 시 자동 실행, Critical Path 100% 커버
3. **Cross-browser 호환성**: Chromium, Firefox, WebKit 지원
4. **테스트 안정성**: Flaky rate < 5%, 실행 시간 < 5분

## KPI

| 지표 | 목표 |
|------|------|
| Critical Path 커버리지 | 100% |
| Flaky Test Rate | < 5% |
| 전체 실행 시간 | < 5분 |
| 버그 탐지율 | 배포 전 90% |

## 테스트 범위

### 포함
- 인증 플로우 (로그인, 회원가입, 로그아웃)
- 상품 관리 (목록, 필터, 검색, 상세)
- 장바구니 (추가, 수량 변경, 삭제)
- 주문/결제 (배송지, 결제, 주문 완료)
- UI/UX (반응형, 접근성)

### 제외
- 백엔드 API 유닛 테스트
- 성능 테스트 (부하, 스트레스)
- 보안 테스트 (침투, SQL Injection)

## 테스트 환경

| 환경 | URL | 용도 |
|------|-----|------|
| Local | http://localhost:3000 | 개발 중 테스트 |
| Staging | https://staging.fresh.com | 배포 전 검증 |
| Production | https://fresh.com | Smoke test (읽기 전용) |

## 브라우저 매트릭스

| 브라우저 | 우선순위 | 테스트 범위 |
|----------|----------|-------------|
| Chromium | P0 | 전체 시나리오 |
| Firefox | P1 | Critical Path만 |
| WebKit | P1 | Critical Path만 |

## 실행 전략

### 로컬 개발
```bash
npm run test:e2e -- login.spec.ts  # 단일 테스트
npm run test:e2e:ui                # UI 모드
```

### CI/CD (PR)
- P0만 실행 (15분 타임아웃)
- 실패 시 배포 차단

### CI/CD (Main)
- P0 + P1 실행 (30분 타임아웃)
- 3개 브라우저 테스트

### Nightly
- 전체 스위트 실행 (60분 타임아웃)
- 회귀 테스트

## 테스트 우선순위

- **P0 (Critical)**: 핵심 비즈니스 플로우, 실패 시 배포 차단 (7개)
- **P1 (High)**: 주요 기능, 실패 시 경고 (8개)
- **P2 (Medium)**: 부가 기능, 실패 시 모니터링 (5개)
- **P3 (Low)**: Nice-to-have, 실패 시 참고 (3개)

자세한 시나리오는 [E2E_TEST_SCENARIOS.md](./E2E_TEST_SCENARIOS.md) 참조
