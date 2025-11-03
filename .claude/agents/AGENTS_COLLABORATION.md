# 에이전트 간 협업 가이드

4개의 E2E 테스트 에이전트 간 역할 분담 및 협업 프로세스를 명확히 정의합니다.

## 역할 분담 명확화

### playwright-e2e-expert
- **역할**: 수동 코드 작성, 설계, 베스트 프랙티스
- **트리거**: 
  - "E2E 테스트 작성해줘" (Codegen 언급 없을 때)
  - "Page Object 작성해줘"
  - "테스트 설계해줘"
  - "tests/temp/*-gen.spec.ts 검토해줘"
- **협업**: codegen-assistant의 결과 검토 및 개선
- **담당 범위**:
  - Page Object 수동 작성
  - 테스트 설계 및 전략
  - 코드 리팩토링
  - Flaky test 구조적 개선

### playwright-codegen-assistant
- **역할**: Codegen으로 생성된 코드만 최적화
- **트리거**: 
  - "codegen으로 테스트 만들어줘"
  - "tests/temp/*-gen.spec.ts 최적화해줘"
  - "*-gen.spec.ts 파일 최적화"
- **협업**: 최적화 후 e2e-expert에게 검토 요청 권장
- **담당 범위**:
  - Codegen 실행 가이드
  - 생성 코드 초기 최적화
  - 기본 품질 검증

### test-coverage-expert
- **역할**: E2E 테스트 실패 수정, 커버리지 측정
- **트리거**: 
  - "테스트 실패 원인 찾아줘"
  - "E2E 커버리지 측정해줘"
  - "누락된 시나리오 찾아줘"
- **협업**: 실패 분석 후 e2e-expert와 협력
- **담당 범위**:
  - E2E 테스트 실패 원인 분석
  - 타이밍/셀렉터/네트워크 이슈 수정
  - 시나리오 커버리지 측정
  - Critical Path 100% 달성

### task-master-e2e-coordinator
- **역할**: 대규모 프로젝트 관리만
- **트리거**: 
  - "전체 E2E 테스트 프로젝트 관리해줘"
  - "10개 이상 시나리오 프로젝트"
  - "프로젝트 진행률 확인"
- **협업**: 다른 에이전트들에게 작업 할당
- **담당 범위**:
  - 프로젝트 구조화 (Phase → Task)
  - 진행률 추적 및 ETA 계산
  - 병렬 작업 조정
  - 의존성 관리

## 협업 워크플로우

### 시나리오 1: Codegen으로 빠른 테스트 생성

```
1. 사용자: "codegen으로 로그인 테스트 만들어줘"
2. playwright-codegen-assistant 활성화
   → Codegen 실행 가이드
   → 코드 생성 및 초기 최적화
3. playwright-e2e-expert 검토
   → 베스트 프랙티스 적용
   → 추가 개선 사항 제안
4. test-coverage-expert 검증 (선택)
   → 커버리지 확인
   → 누락 시나리오 식별
```

### 시나리오 2: 수동 테스트 작성

```
1. 사용자: "로그인 테스트 작성해줘"
2. playwright-e2e-expert 활성화
   → 직접 코드 작성
   → Page Object 패턴 적용
3. test-coverage-expert 검증 (실패 시)
   → 실패 원인 분석
   → 수정 제안
```

### 시나리오 3: 대규모 프로젝트

```
1. 사용자: "전체 E2E 테스트 프로젝트 관리해줘"
2. task-master-e2e-coordinator 활성화
   → 프로젝트 초기화 (45 tasks)
   → Phase 구조화
3. playwright-e2e-expert에게 작업 할당
   → Task 1.1: BasePage.ts 구현
   → Task 2.1: LoginPage.ts 구현
4. test-coverage-expert 검증 (Phase 완료 시)
   → 커버리지 측정
   → 누락 시나리오 식별
5. task-master-e2e-coordinator 업데이트
   → 진행률 계산
   → ETA 예측
```

### 시나리오 4: 테스트 실패 수정

```
1. 사용자: "테스트 실패 원인 찾아줘"
2. test-coverage-expert 활성화
   → 실패 원인 분석
   → 수정 제안
3. playwright-e2e-expert 협력 (필요 시)
   → 구조적 개선
   → 베스트 프랙티스 적용
```

## 역할 겹침 해소

### 트리거 분기 가이드

#### Codegen 관련
| 요청 패턴 | 담당 에이전트 |
|----------|--------------|
| "codegen으로 테스트 만들어줘" | playwright-codegen-assistant |
| "codegen으로 기록해줘" | playwright-codegen-assistant |
| "tests/temp/*-gen.spec.ts 최적화해줘" | playwright-codegen-assistant |
| "*-gen.spec.ts 파일 최적화" | playwright-codegen-assistant |

#### 수동 작성 관련
| 요청 패턴 | 담당 에이전트 |
|----------|--------------|
| "E2E 테스트 작성해줘" | playwright-e2e-expert |
| "Page Object 작성해줘" | playwright-e2e-expert |
| "테스트 설계해줘" | playwright-e2e-expert |
| "tests/temp/*-gen.spec.ts 검토해줘" | playwright-e2e-expert |

#### 커버리지/실패 관련
| 요청 패턴 | 담당 에이전트 |
|----------|--------------|
| "테스트 실패 원인 찾아줘" | test-coverage-expert |
| "E2E 커버리지 측정해줘" | test-coverage-expert |
| "누락된 시나리오 찾아줘" | test-coverage-expert |
| "Flaky test 수정" | test-coverage-expert |

#### 프로젝트 관리 관련
| 요청 패턴 | 담당 에이전트 |
|----------|--------------|
| "전체 E2E 테스트 프로젝트 관리해줘" | task-master-e2e-coordinator |
| "10개 이상 시나리오 프로젝트" | task-master-e2e-coordinator |
| "프로젝트 진행률 확인" | task-master-e2e-coordinator |

### 프로젝트 규모 분기

| 규모 | 담당 에이전트 |
|------|--------------|
| < 10개 시나리오 | playwright-e2e-expert 직접 처리 |
| ≥ 10개 시나리오 | task-master-e2e-coordinator 관리 |

## 협업 체크리스트

### playwright-codegen-assistant 작업 완료 시
- [ ] playwright-e2e-expert에게 검토 요청 권장
- [ ] 기본 실행 검증 완료
- [ ] 임시 파일 정리 안내

### playwright-e2e-expert 작업 완료 시
- [ ] test-coverage-expert에게 커버리지 확인 요청 (선택)
- [ ] 베스트 프랙티스 적용 확인

### test-coverage-expert 작업 완료 시
- [ ] Critical Path 100% 달성 확인
- [ ] Flaky rate < 5% 확인
- [ ] playwright-e2e-expert에게 구조적 개선 제안 (필요 시)

### task-master-e2e-coordinator 작업 완료 시
- [ ] 다른 에이전트에게 작업 할당
- [ ] 진행률 업데이트
- [ ] 블로커 자동 감지

## 협업 우선순위

1. **빠른 프로토타입**: codegen-assistant → e2e-expert 검토
2. **품질 중시**: e2e-expert 직접 작성 → coverage-expert 검증
3. **대규모 프로젝트**: coordinator → e2e-expert → coverage-expert

## 참고 문서

- 각 에이전트의 상세 가이드는 해당 `.md` 파일 참조
- 프로젝트 문서: `claudedocs/` 디렉토리

