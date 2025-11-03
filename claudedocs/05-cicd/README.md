# CI/CD 통합 및 프로젝트 관리 (CI/CD & Project Management)

CI/CD 파이프라인 통합 및 프로젝트 관리 도구 설정입니다.

## 파일 목록

### [CI_CD_INTEGRATION.md](./CI_CD_INTEGRATION.md)
**CI/CD 통합 가이드**
- 실행 전략 (PR, Main, Nightly)
- GitHub Actions 워크플로우 설정
- 환경 변수 관리
- 품질 게이트
- 리포트 및 알림

**핵심**: PR 시 P0만 실행 (15분), 실패 시 배포 차단

### [TASK_MASTER_SETUP.md](./TASK_MASTER_SETUP.md)
**Task Master MCP 설정 가이드**
- Task Master 개념
- Claude Desktop 설정
- 프로젝트 초기화
- 작업 관리 방법

**핵심**: 45개 작업 체계적 관리, 의존성 자동 검증

## 사용 방법

**CI/CD 설정**: CI_CD_INTEGRATION.md → GitHub Actions 워크플로우 작성
**프로젝트 관리**: TASK_MASTER_SETUP.md → 프로젝트 초기화
