# 📊 JaCoCo 코드 커버리지 가이드

**프로젝트:** Fresh E-commerce API
**빌드 도구:** Gradle
**커버리지 도구:** JaCoCo 0.8.11
**생성 일시:** 2025-11-03

---

## 🎯 개요

JaCoCo (Java Code Coverage)는 Java 애플리케이션의 코드 커버리지를 측정하는 도구입니다.
이 가이드는 Fresh E-commerce API 프로젝트에서 JaCoCo를 사용하여 테스트 커버리지를 측정하고 분석하는 방법을 설명합니다.

---

## 🚀 빠른 시작

### 1. 커버리지 리포트 생성

```bash
# 방법 1: Gradle Task 사용
cd apps/api
./gradlew test jacocoTestReport

# 방법 2: 커스텀 스크립트 사용 (권장)
./scripts/coverage.sh

# 방법 3: 리포트 생성 + 브라우저 자동 열기
./scripts/coverage.sh --open
```

### 2. 커버리지 검증

```bash
# 커버리지 임계값 검증
./gradlew jacocoTestCoverageVerification

# 또는 스크립트 사용
./scripts/coverage.sh --verify
```

### 3. 리포트 열기

```bash
# HTML 리포트 브라우저에서 열기
open build/reports/jacoco/test/html/index.html

# 또는 Gradle Task 사용
./gradlew openCoverageReport
```

---

## 📋 사전 요구사항

### Java 설치 확인

```bash
# Java 버전 확인
java -version

# 예상 출력: Java 17 이상
# openjdk version "17.0.x" ...
```

**Java가 설치되지 않은 경우:**

```bash
# macOS (Homebrew)
brew install openjdk@17

# 환경 변수 설정
export JAVA_HOME=$(/usr/libexec/java_home -v 17)
```

### Gradle 확인

```bash
# Gradle Wrapper 사용 (권장)
./gradlew --version

# 예상 출력:
# Gradle 8.x
# ...
```

---

## 🎨 JaCoCo 설정 상세

### build.gradle 설정

현재 프로젝트의 JaCoCo 설정은 다음과 같습니다:

```gradle
jacoco {
    toolVersion = "0.8.11"
    reportsDirectory = layout.buildDirectory.dir('reports/jacoco')
}
```

### 리포트 형식

JaCoCo는 3가지 형식의 리포트를 생성합니다:

| 형식 | 위치 | 용도 |
|------|------|------|
| **HTML** | `build/reports/jacoco/test/html/` | 개발자용 (브라우저) |
| **XML** | `build/reports/jacoco/test/jacocoTestReport.xml` | CI/CD, SonarQube |
| **CSV** | `build/reports/jacoco/test/jacocoTestReport.csv` | 데이터 분석 |

### 커버리지 제외 대상

다음 패키지/클래스는 커버리지 측정에서 제외됩니다:

```gradle
// DTO (Data Transfer Object) - 로직 없음
'**/dto/**',

// Configuration 클래스 - Spring 설정
'**/config/**',

// Entity 클래스 - JPA 엔티티
'**/entity/**',

// Application 진입점
'**/*Application.class',

// 예외 클래스
'**/exception/**',

// 상수 클래스
'**/constants/**',
'**/enums/**'
```

**이유:** 이러한 클래스들은 주로 데이터를 담거나 설정을 정의하는 역할만 하며, 테스트가 필요한 비즈니스 로직을 포함하지 않습니다.

---

## 🎯 커버리지 임계값

### 전체 프로젝트 수준

| 지표 | 최소 요구사항 | 설명 |
|------|--------------|------|
| **Line Coverage** | 60% | 전체 라인 중 60% 이상 실행되어야 함 |
| **Branch Coverage** | 50% | 분기문 (if/switch) 중 50% 이상 테스트되어야 함 |

### 클래스 단위

| 지표 | 최소 요구사항 | 설명 |
|------|--------------|------|
| **Line Coverage** | 70% | 각 클래스는 70% 이상 커버되어야 함 |

**임계값 조정:**

`build.gradle` 파일에서 수정 가능:

```gradle
jacocoTestCoverageVerification {
    violationRules {
        rule {
            limit {
                counter = 'LINE'
                value = 'COVEREDRATIO'
                minimum = 0.60  // 여기서 조정 (0.60 = 60%)
            }
        }
    }
}
```

---

## 📊 리포트 읽는 방법

### HTML 리포트 구조

```
build/reports/jacoco/test/html/
├── index.html              # 전체 요약
├── com.fresh.ecommerce/    # 패키지별 리포트
│   ├── service/            # 서비스 레이어
│   ├── controller/         # 컨트롤러 레이어
│   ├── repository/         # 리포지토리 레이어
│   └── ...
└── .resources/             # CSS, JS
```

### 커버리지 지표 설명

#### 1. Instruction Coverage (명령어 커버리지)
- **의미:** 바이트코드 명령어 수준의 커버리지
- **가장 세밀한 측정 단위**
- 예: `int x = a + b;` → 여러 개의 바이트코드 명령어로 컴파일됨

#### 2. Branch Coverage (분기 커버리지)
- **의미:** if/switch 문의 모든 경로가 테스트되었는지
- 예:
  ```java
  if (user != null) {  // 두 가지 경로: true, false
      return user.getName();
  }
  ```
- **목표:** 두 경로 모두 테스트

#### 3. Line Coverage (라인 커버리지)
- **의미:** 소스 코드 라인이 실행되었는지
- **가장 직관적인 지표**
- 녹색: 실행됨, 빨간색: 실행 안 됨, 노란색: 부분 실행

#### 4. Complexity (복잡도)
- **의미:** 코드의 복잡도 (Cyclomatic Complexity)
- 높을수록 테스트하기 어려움
- **권장:** 메서드당 10 이하

#### 5. Method Coverage (메서드 커버리지)
- **의미:** 메서드가 한 번이라도 호출되었는지
- 예: `public void save() { ... }` → 호출됨 여부

#### 6. Class Coverage (클래스 커버리지)
- **의미:** 클래스의 최소 하나의 메서드가 실행되었는지

---

## 🛠️ Gradle Tasks

### 기본 Tasks

```bash
# 1. 테스트 실행
./gradlew test

# 2. 커버리지 리포트 생성
./gradlew jacocoTestReport

# 3. 커버리지 검증
./gradlew jacocoTestCoverageVerification

# 4. 전체 실행 (테스트 + 리포트 + 검증)
./gradlew coverageReport
```

### 커스텀 Tasks

```bash
# 1. 커버리지 리포트 열기
./gradlew openCoverageReport

# 2. 특정 테스트만 실행
./gradlew test --tests "*AuthServiceTest"

# 3. 병렬 테스트 실행
./gradlew test --parallel --max-workers=4
```

### Task 의존성

```
test
 └─> jacocoTestReport (finalizedBy)
      └─> jacocoTestCoverageVerification (finalizedBy)
```

**의미:** `./gradlew test`를 실행하면 자동으로 리포트 생성 및 검증까지 진행됩니다.

---

## 📁 리포트 출력 위치

```
apps/api/build/
└── reports/
    └── jacoco/
        └── test/
            ├── html/                           # HTML 리포트
            │   ├── index.html                  # 전체 요약
            │   └── com.fresh.ecommerce/        # 패키지별 상세
            ├── jacocoTestReport.xml            # XML 리포트 (CI/CD용)
            └── jacocoTestReport.csv            # CSV 리포트 (분석용)
```

---

## 💻 스크립트 사용법

### coverage.sh 스크립트

위치: `apps/api/scripts/coverage.sh`

#### 기본 사용

```bash
# 1. 커버리지 리포트 생성
./scripts/coverage.sh

# 2. 리포트 생성 + 브라우저 열기
./scripts/coverage.sh --open

# 3. 커버리지 검증만 실행
./scripts/coverage.sh --verify

# 4. 빌드 클린 + 리포트 생성
./scripts/coverage.sh --clean

# 5. 조합 사용
./scripts/coverage.sh --clean --open
```

#### 옵션 상세

| 옵션 | 단축키 | 설명 |
|------|--------|------|
| `--open` | `-o` | 리포트 생성 후 브라우저에서 자동으로 열기 |
| `--verify` | `-v` | 커버리지 검증만 실행 (리포트 생성 안 함) |
| `--clean` | `-c` | 빌드 디렉토리 정리 후 테스트 실행 |
| `--help` | `-h` | 도움말 표시 |

#### 스크립트 출력 예시

```bash
$ ./scripts/coverage.sh --open

━━━━━━━━━━━━━━━━━━━���━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 Generating JaCoCo Coverage Report...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

> Task :test
AuthServiceTest > testLogin() PASSED
AuthServiceTest > testRegister() PASSED

BUILD SUCCESSFUL in 5s
3 actionable tasks: 3 executed

========================================
✅ JaCoCo Coverage Report Generated!
========================================
HTML Report: build/reports/jacoco/test/html/index.html
XML Report:  build/reports/jacoco/test/jacocoTestReport.xml
CSV Report:  build/reports/jacoco/test/jacocoTestReport.csv
========================================

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🎯 Verifying Coverage Thresholds...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Coverage Verification Passed

📊 Coverage Summary:

  Instruction Coverage: 75.2% (1523/2025)
  Branch Coverage:      68.4% (134/196)
  Line Coverage:        71.8% (412/574)
  Method Coverage:      80.5% (66/82)

🌐 Opening HTML report in browser...

✨ Coverage Analysis Complete!
```

---

## 📈 커버리지 향상 전략

### 1. 우선순위 결정

**High Priority (즉시 테스트):**
- Service 레이어 (비즈니스 로직)
- Controller 레이어 (API 엔드포인트)
- Security 관련 코드
- 데이터 검증 로직

**Medium Priority:**
- Util 클래스
- Helper 메서드
- Custom Exception

**Low Priority (테스트 불필요):**
- DTO, Entity
- Configuration
- Constants

### 2. 테스트 작성 가이드

```java
// 예시: AuthService 테스트
@Test
void testLoginSuccess() {
    // Given: 테스트 데이터 준비
    User user = new User("test@fresh.com", "password123");

    // When: 테스트 실행
    AuthResponse response = authService.login(user);

    // Then: 결과 검증
    assertThat(response.getToken()).isNotNull();
    assertThat(response.getUser().getEmail()).isEqualTo("test@fresh.com");
}

@Test
void testLoginFailure() {
    // Given
    User invalidUser = new User("wrong@email.com", "wrongpass");

    // When & Then
    assertThatThrownBy(() -> authService.login(invalidUser))
        .isInstanceOf(AuthenticationException.class)
        .hasMessage("Invalid credentials");
}
```

### 3. 커버리지 갭 찾기

```bash
# 1. HTML 리포트에서 빨간색(미실행) 라인 확인
open build/reports/jacoco/test/html/index.html

# 2. 커버리지 낮은 클래스 식별
# - 리포트에서 "Coverage" 컬럼 정렬
# - 50% 미만 클래스 우선 처리

# 3. 브랜치 커버리지 확인
# - 노란색 라인: 일부 경로만 테스트됨
# - if/else 양쪽 모두 테스트 추가
```

---

## 🔄 CI/CD 통합

### GitHub Actions 예시

```yaml
name: Test Coverage

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  test-coverage:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v3

      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
          distribution: 'temurin'

      - name: Grant execute permission
        run: chmod +x apps/api/gradlew

      - name: Run tests with coverage
        working-directory: apps/api
        run: ./gradlew test jacocoTestReport

      - name: Verify coverage thresholds
        working-directory: apps/api
        run: ./gradlew jacocoTestCoverageVerification

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: apps/api/build/reports/jacoco/test/jacocoTestReport.xml
          fail_ci_if_error: true
```

### SonarQube 통합

```bash
# SonarQube 스캔 실행
./gradlew sonar \
  -Dsonar.projectKey=fresh-ecommerce-api \
  -Dsonar.host.url=http://localhost:9000 \
  -Dsonar.login=your-token \
  -Dsonar.coverage.jacoco.xmlReportPaths=build/reports/jacoco/test/jacocoTestReport.xml
```

---

## 🐛 문제 해결

### 1. Java가 설치되지 않음

**에러:**
```
Unable to locate a Java Runtime.
```

**해결:**
```bash
# macOS
brew install openjdk@17
export JAVA_HOME=$(/usr/libexec/java_home -v 17)

# 확인
java -version
```

### 2. Gradle Wrapper 권한 오류

**에러:**
```
Permission denied: ./gradlew
```

**해결:**
```bash
chmod +x gradlew
chmod +x scripts/coverage.sh
```

### 3. 커버리지 리포트가 생성되지 않음

**원인:** 테스트가 실패하면 리포트가 생성되지 않습니다.

**해결:**
```bash
# 1. 테스트 실패 원인 확인
./gradlew test --info

# 2. 실패한 테스트 수정 후 재실행
./gradlew clean test jacocoTestReport
```

### 4. 커버리지 검증 실패

**에러:**
```
Rule violated for bundle fresh-ecommerce-api:
  lines covered ratio is 0.45, but expected minimum is 0.60
```

**해결:**
1. **옵션 A:** 테스트 추가하여 커버리지 향상
2. **옵션 B:** 임계값 조정 (권장하지 않음)
   ```gradle
   // build.gradle
   minimum = 0.45  // 60% → 45%로 낮춤
   ```

### 5. 특정 클래스 제외

**방법 1: build.gradle에서 제외**
```gradle
jacocoTestReport {
    afterEvaluate {
        classDirectories.setFrom(files(classDirectories.files.collect {
            fileTree(dir: it, exclude: [
                '**/MyUntestableClass.class',
                '**/generated/**'
            ])
        }))
    }
}
```

**방법 2: @Generated 어노테이션 사용**
```java
@Generated  // JaCoCo가 자동으로 제외
public class AutoGeneratedCode {
    // ...
}
```

---

## 📚 참고 자료

### 공식 문서

- [JaCoCo 공식 문서](https://www.jacoco.org/jacoco/trunk/doc/)
- [Gradle JaCoCo Plugin](https://docs.gradle.org/current/userguide/jacoco_plugin.html)
- [Spring Boot Testing](https://spring.io/guides/gs/testing-web/)

### 관련 파일

- [`build.gradle`](build.gradle) - JaCoCo 설정
- [`scripts/coverage.sh`](scripts/coverage.sh) - 커버리지 스크립트
- `src/test/` - 테스트 코드

### 프로젝트 현황

| 항목 | 값 |
|------|-----|
| **Java 파일** | 25개 |
| **테스트 파일** | 2개 |
| **예상 커버리지** | 40-50% (초기) |
| **목표 커버리지** | 80%+ |

---

## 🎯 다음 단계

### 1. 즉시 실행 (5분)

```bash
cd apps/api

# 1. 현재 커버리지 확인
./scripts/coverage.sh --open

# 2. 커버리지 리포트 분석
# - 어떤 클래스가 테스트되지 않았는지 확인
# - 우선순위 높은 클래스 식별
```

### 2. 단기 목표 (1주)

- [ ] Service 레이어 테스트 추가 (AuthService, UserService 등)
- [ ] Controller 레이어 테스트 추가 (REST API 엔드포인트)
- [ ] 커버리지 60% 달성

### 3. 중기 목표 (1개월)

- [ ] Repository 레이어 테스트 추가
- [ ] Security 관련 테스트 추가
- [ ] 커버리지 80% 달성
- [ ] CI/CD 파이프라인에 커버리지 검증 추가

### 4. 장기 목표 (3개월)

- [ ] 전체 프로젝트 커버리지 90%+ 달성
- [ ] SonarQube 통합
- [ ] PR마다 커버리지 변화 추적
- [ ] 코드 품질 대시보드 구축

---

## ✅ 체크리스트

**커버리지 측정 시작 전:**
- [ ] Java 17 설치 확인
- [ ] Gradle 빌드 성공 확인
- [ ] 테스트 코드 존재 확인

**커버리지 리포트 생성:**
- [ ] `./gradlew test jacocoTestReport` 실행
- [ ] HTML 리포트 생성 확인
- [ ] XML/CSV 리포트 생성 확인

**커버리지 분석:**
- [ ] 전체 커버리지 확인 (Line, Branch, Method)
- [ ] 클래스별 커버리지 확인
- [ ] 미커버 코드 식별
- [ ] 우선순위 결정

**테스트 추가:**
- [ ] Service 레이어 테스트 작성
- [ ] Controller ��이어 테스트 작성
- [ ] 브랜치 커버리지 향상 (if/else 양쪽 테스트)
- [ ] Edge case 테스트 추가

**검증:**
- [ ] 커버리지 임계값 충족 확인
- [ ] CI/CD 파이프라인 통합
- [ ] PR에 커버리지 리포트 추가

---

**작성일:** 2025-11-03
**최종 업데이트:** 2025-11-03
**버전:** 1.0.0
