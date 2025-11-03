# 전략 및 계획 (Strategy & Planning)

E2E 테스트의 전체 전략, 계획, 시나리오 명세입니다.

## 파일 목록

### [E2E_TEST_STRATEGY.md](./E2E_TEST_STRATEGY.md)
**전체 테스트 전략 및 방법론**
- 테스트 목표 및 범위
- 테스트 환경 및 브라우저 매트릭스
- 실행 전략 (로컬, CI/CD)
- 테스트 우선순위 (P0~P3)
- KPI 및 성공 기준

### [E2E_PROJECT_PLAN.md](./E2E_PROJECT_PLAN.md)
**프로젝트 관리 및 작업 계획**
- 45개 작업 (Phase 4개)
- 의존성 그래프
- 타임라인 (2-3주)
- 병렬 작업 전략
- 마일스톤

### [E2E_TEST_SCENARIOS.md](./E2E_TEST_SCENARIOS.md)
**25개 테스트 시나리오 목록**
- Given-When-Then 패턴
- 우선순위별 분류 (P0~P3)
- 실행 시간 및 실행 순서
- 테스트 데이터 참조

**주요 시나리오**: 인증(7), 상품(7), 장바구니(4), 주문/결제(3), UI/UX(4), 여정(2)

## 사용 방법

**프로젝트 시작 시**: E2E_TEST_STRATEGY.md → E2E_PROJECT_PLAN.md → E2E_TEST_SCENARIOS.md 순서로 검토
