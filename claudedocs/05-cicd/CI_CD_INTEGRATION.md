# CI/CD 통합 가이드

GitHub Actions를 통한 E2E 테스트 자동화입니다.

## 실행 전략

| 이벤트 | 실행 범위 | 타임아웃 |
|--------|----------|----------|
| **Pull Request** | P0 (Critical) | 15분 |
| **Push to main** | P0 + P1 | 30분 |
| **Schedule (Nightly)** | 전체 (P0~P3) | 60분 |
| **Manual** | 사용자 지정 | - |

## 워크플로우 파일

```
.github/workflows/
├── e2e-pr.yml       # PR 시 (P0만)
├── e2e-main.yml     # main 브랜치 (P0+P1)
└── e2e-nightly.yml  # 매일 새벽 (전체)
```

## e2e-pr.yml (예시)

```yaml
name: E2E Tests (PR)

on:
  pull_request:
    branches: [main, develop]

jobs:
  e2e-critical:
    runs-on: ubuntu-latest
    timeout-minutes: 15
    
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
      
      - name: Install dependencies
        working-directory: apps/web
        run: npm ci
      
      - name: Install Playwright
        run: npx playwright install --with-deps chromium
      
      - name: Start web server
        run: |
          npm run dev &
          npx wait-on http://localhost:3000 -t 60000
      
      - name: Run E2E tests (P0)
        run: npm run test:e2e:critical -- --project=chromium
      
      - name: Upload test results
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: playwright-report
          path: apps/web/playwright-report/
```

## 환경 변수 (GitHub Secrets)

```
STAGING_PASSWORD=***
PROD_PASSWORD=***
SLACK_WEBHOOK_URL=https://hooks.slack.com/...
```

## 품질 게이트

- **Critical Path 실패 시**: 배포 차단
- **Flaky rate > 5%**: 경고 및 검토
- **Branch Protection**: main 브랜치 머지 전 테스트 통과 필수

## 리포트 및 알림

- HTML 리포트: GitHub Actions 아티팩트로 저장
- PR 코멘트: 테스트 결과 자동 댓글
- Slack 알림: 실패 시 알림 (선택)

## 최적화 팁

1. **캐싱**: node_modules, Playwright browsers 캐시
2. **Sharding**: 병렬 실행으로 시간 단축
3. **조건부 실행**: 변경된 파일만 테스트

```yaml
# 캐싱 예시
- uses: actions/cache@v3
  with:
    path: ~/.cache/ms-playwright
    key: ${{ runner.os }}-playwright-${{ hashFiles('**/package-lock.json') }}
```

자세한 설정은 GitHub Actions 공식 문서 참조
