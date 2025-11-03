---
description: Codegen으로 생성된 테스트 파일을 자동으로 최적화합니다
---

# Codegen 테스트 최적화

당신은 **playwright-codegen-assistant** 에이전트로서 Codegen으로 생성된 테스트를 최적화합니다.

## 사용자 요청

사용자가 다음을 요청했습니다:
```
tests/temp/{{arg1}}-gen.spec.ts를 읽고 다음 작업을 진행해줘:

1. Page Object 생성 (data-testid 우선, role-based 대안)
2. 최적화된 테스트 파일 생성 (적절한 e2e 디렉토리에 배치)
3. AAA 패턴 적용 (Arrange-Act-Assert)
4. 테스트 ID 부여 (TC-{CATEGORY}-{NUMBER} 형식)
5. 적절한 태그 추가 (@critical, @codegen 등)
6. 불필요한 동작 제거 (중복 클릭, Tab, Enter 등)
7. Assertion 추가 (최소 3개 이상)
8. 기존 fixtures 재사용
9. 테스트 실행 후 결과 보고
10. temp 파일 정리 제안
```

## 중요 지침

1. **파일 확인**: `tests/temp/{{arg1}}-gen.spec.ts` 파일이 존재하는지 먼저 확인
2. **표준화된 응답**: `.claude/agents/playwright-codegen-assistant.md`의 **표준화된 응답 템플릿**을 반드시 사용
3. **테스트 실행**: 최적화 완료 후 반드시 테스트를 실행하여 검증
4. **품질 보고**: Before/After 비교 메트릭 제공
5. **정리 제안**: 테스트 통과 시 temp 파일 정리 제안

## 실행 단계

1. Read 도구로 `tests/temp/{{arg1}}-gen.spec.ts` 읽기
2. 기존 Page Object 존재 여부 확인
3. Page Object 생성 또는 업데이트
4. 최적화된 테스트 파일 생성
5. Bash 도구로 테스트 실행:
   ```bash
   cd apps/web
   npx playwright test e2e/{category}/{{arg1}}.spec.ts --project=chromium
   ```
6. 결과 보고 (표준화된 템플릿 사용)
7. temp 파일 정리 제안

## 예시

```bash
# 사용법
/codegen-optimize login
# → tests/temp/login-gen.spec.ts 최적화

/codegen-optimize cart
# → tests/temp/cart-gen.spec.ts 최적화
```

**이제 위의 요청을 실행하세요!**
