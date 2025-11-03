# 테스트 데이터 관리 (Data Management)

테스트 데이터 관리 전략입니다.

## 파일 목록

### [TEST_DATA_MANAGEMENT.md](./TEST_DATA_MANAGEMENT.md)
**테스트 데이터 관리 가이드**
- 데이터 관리 원칙 (FIRST)
- 데이터 유형 (Static, Dynamic, Fixtures)
- Fixtures 구조
- 동적 데이터 생성
- 환경별 데이터 관리
- 데이터 격리 전략

**핵심**: 고정 데이터는 Static, 회원가입 등은 Dynamic, 재사용 상태는 Fixtures

## 사용 방법

**Fixtures 사용**: `import { testUsers } from '@/fixtures/users.fixture'`
**동적 생성**: `import { generateRandomUser } from '@/fixtures/data-generator'`
