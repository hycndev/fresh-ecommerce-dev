# Task Master MCP 설정 가이드

Task Master MCP를 활용한 E2E 테스트 프로젝트 관리입니다.

## Task Master란?

복잡한 프로젝트의 작업 추적, 의존성 관리, 진행률 계산을 자동화하는 도구입니다.

### 주요 기능

- 계층적 구조: Project → Phase → Task
- 의존성 추적: 자동 검증 및 차단 감지
- 진행률 계산: 실시간 자동 계산
- ETA 예측: 예상 완료 시간 계산

## 설정

### Claude Desktop 설정

```json
{
  "mcpServers": {
    "taskmaster": {
      "command": "npx",
      "args": ["-y", "@taskmaster/mcp-server"]
    }
  }
}
```

## 사용 방법

### 프로젝트 초기화

```
"Task Master를 사용하여 E2E 테스트 프로젝트를 초기화해줘"
```

자동으로:
1. `task-master-e2e-coordinator` 페르소나 활성화
2. E2E_PROJECT_PLAN.md 읽기
3. 프로젝트 생성 및 작업 구조화

### 작업 관리

- 작업 시작: `startTask(taskId)`
- 진행률 업데이트: `updateTaskProgress(taskId, progress)`
- 작업 완료: `completeTask(taskId)`
- 상태 조회: `getProjectStatus(projectId)`

## 주요 용도

- 45개 작업 체계적 관리
- 의존성 자동 검증 (BasePage → LoginPage → CheckoutPage)
- 병렬 작업 추적
- 진행률 실시간 확인

자세한 내용은 [E2E_PROJECT_PLAN.md](../01-strategy/E2E_PROJECT_PLAN.md) 참조
