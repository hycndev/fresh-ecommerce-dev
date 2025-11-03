# 가이드 및 베스트 프랙티스 (Guides & Best Practices)

테스트 작성 가이드, 패턴 가이드, 베스트 프랙티스입니다.

## 파일 목록

### [PAGE_OBJECT_GUIDE.md](./PAGE_OBJECT_GUIDE.md)
**Page Object 패턴 가이드**
- 패턴 개념 및 장점
- 기본 구조 및 작성 원칙
- 구현 예시 (LoginPage)
- 안티 패턴

**핵심**: Selectors는 private, Actions는 public, Assertion은 테스트에서

### [PLAYWRIGHT_BEST_PRACTICES.md](./PLAYWRIGHT_BEST_PRACTICES.md)
**Playwright 베스트 프랙티스**
- 셀렉터 전략 (data-testid 우선)
- 안정적인 대기 처리
- Flaky Test 방지
- 성능 최적화
- 디버깅 전략

**핵심**: ❌ `waitForTimeout` 절대 사용 금지, ✅ 명시적 대기 사용

### [TEST_MODULE_USAGE_GUIDE.md](./TEST_MODULE_USAGE_GUIDE.md)
**테스트 모듈 사용 가이드**
- 디렉토리 구조
- BasePage 주요 메서드
- Fixtures 사용법
- 테스트 실행 명령어
- 간단한 예제

**핵심**: BasePage, Fixtures, Data Generator 사용법

## 사용 방법

**Page Object 작성 시**: PAGE_OBJECT_GUIDE.md 참조
**테스트 작성 시**: PLAYWRIGHT_BEST_PRACTICES.md + TEST_MODULE_USAGE_GUIDE.md 참조
