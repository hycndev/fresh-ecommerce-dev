# 📖 Claude Docs - Fresh E-Commerce E2E 테스트 문서

이 디렉토리는 Fresh E-Commerce 플랫폼의 E2E 테스트 관련 모든 문서를 포함합니다.

## 📂 디렉토리 구조

```
claudedocs/
├── 01-strategy/          # 전략 및 계획
├── 02-guides/            # 가이드 및 베스트 프랙티스
├── 03-data-management/  # 테스트 데이터 관리
├── 04-automation/       # 자동화 및 워크플로우
├── 05-cicd/             # CI/CD 통합 및 프로젝트 관리
└── README.md            # 이 파일
```

## 📋 카테고리별 문서

### 1. 📋 [전략 및 계획](./01-strategy/)
- **E2E_TEST_STRATEGY.md**: 전체 테스트 전략 및 방법론
- **E2E_PROJECT_PLAN.md**: 프로젝트 관리 및 작업 계획
- **E2E_TEST_SCENARIOS.md**: 상세 테스트 시나리오 명세

**언제 읽나요?**
- 프로젝트 시작 전 전체 전략 파악
- 작업 계획 수립 및 일정 관리
- 테스트 시나리오 작성 시 참조

### 2. 📚 [가이드 및 베스트 프랙티스](./02-guides/)
- **PAGE_OBJECT_GUIDE.md**: Page Object 패턴 완벽 가이드
- **PLAYWRIGHT_BEST_PRACTICES.md**: Playwright 베스트 프랙티스 모음
- **TEST_MODULE_USAGE_GUIDE.md**: 테스트 모듈 사용 완벽 가이드

**언제 읽나요?**
- Page Object 작성 시 패턴 가이드 참조
- 테스트 작성 시 베스트 프랙티스 확인
- 모듈 사용법이 궁금할 때

### 3. 💾 [테스트 데이터 관리](./03-data-management/)
- **TEST_DATA_MANAGEMENT.md**: 테스트 데이터 관리 완벽 가이드

**언제 읽나요?**
- Fixtures 구조 이해 필요 시
- 동적 데이터 생성 방법 확인
- 환경별 데이터 설정 필요 시

### 4. ⚙️ [자동화 및 워크플로우](./04-automation/)
- **CODEGEN_GUIDE.md**: Playwright Codegen 사용 가이드 (통합)

**언제 읽나요?**
- Playwright Codegen으로 테스트 코드 생성 시
- 빠른 테스트 작성이 필요할 때

### 5. 🚀 [CI/CD 통합 및 프로젝트 관리](./05-cicd/)
- **CI_CD_INTEGRATION.md**: CI/CD 통합 완벽 가이드
- **TASK_MASTER_SETUP.md**: Task Master MCP 설정 가이드

**언제 읽나요?**
- GitHub Actions 워크플로우 설정 시
- CI/CD 파이프라인 구축 시
- 프로젝트 작업 추적이 필요할 때

## 🚀 빠른 시작 가이드

### 새 프로젝트 시작
1. 📋 [01-strategy](./01-strategy/) - 전체 전략 검토
2. 📚 [02-guides](./02-guides/) - 가이드 읽기
3. ⚙️ [04-automation](./04-automation/) - Codegen으로 첫 테스트 만들기

### 테스트 작성 시작
1. 📚 [PAGE_OBJECT_GUIDE.md](./02-guides/PAGE_OBJECT_GUIDE.md) - Page Object 패턴 학습
2. 📚 [TEST_MODULE_USAGE_GUIDE.md](./02-guides/TEST_MODULE_USAGE_GUIDE.md) - 모듈 사용법 확인
3. 💾 [TEST_DATA_MANAGEMENT.md](./03-data-management/TEST_DATA_MANAGEMENT.md) - 데이터 관리 방법

### CI/CD 구축
1. 🚀 [CI_CD_INTEGRATION.md](./05-cicd/CI_CD_INTEGRATION.md) - 워크플로우 설정
2. 🚀 [TASK_MASTER_SETUP.md](./05-cicd/TASK_MASTER_SETUP.md) - 프로젝트 관리 도구 설정

## 📊 문서 요약

| 카테고리 | 문서 수 | 주요 내용 |
|---------|---------|----------|
| 전략 및 계획 | 3개 | 전략, 계획, 시나리오 |
| 가이드 및 베스트 프랙티스 | 3개 | 패턴, 베스트 프랙티스, 사용법 |
| 데이터 관리 | 1개 | Fixtures, 동적 생성, 격리 |
| 자동화 | 1개 | Codegen 가이드 (통합) |
| CI/CD | 2개 | GitHub Actions, Task Master |

**총 10개 문서** (중복 제거 및 핵심 정리 완료)

## 🎯 문서 사용 팁

### 문서 검색
각 디렉토리의 `README.md`에서 해당 카테고리의 문서 목록과 요약을 확인할 수 있습니다.

### 단계별 학습
1. **기초**: 02-guides/TEST_MODULE_USAGE_GUIDE.md
2. **패턴**: 02-guides/PAGE_OBJECT_GUIDE.md
3. **전략**: 01-strategy/E2E_TEST_STRATEGY.md
4. **자동화**: 04-automation/CODEGEN_GUIDE.md
5. **CI/CD**: 05-cicd/CI_CD_INTEGRATION.md

### 참고 순서
- **처음 시작**: 01-strategy → 02-guides → 04-automation
- **테스트 작성**: 02-guides → 03-data-management
- **CI/CD 설정**: 05-cicd

---

**마지막 업데이트**: 2025-10-21  
**프로젝트**: Fresh E-Commerce Platform  
**버전**: 1.0.0

