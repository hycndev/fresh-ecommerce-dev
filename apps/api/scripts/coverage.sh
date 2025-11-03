#!/bin/bash

# ==============================================================================
# JaCoCo 코드 커버리지 리포트 생성 스크립트
# ==============================================================================

# ANSI 색상 코드
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# 프로젝트 루트 디렉토리
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

# 옵션 파싱
OPEN_REPORT=false
VERIFY_ONLY=false
CLEAN_FIRST=false

for arg in "$@"; do
  case $arg in
    --open|-o)
      OPEN_REPORT=true
      ;;
    --verify|-v)
      VERIFY_ONLY=true
      ;;
    --clean|-c)
      CLEAN_FIRST=true
      ;;
    --help|-h)
      echo "Usage: ./scripts/coverage.sh [OPTIONS]"
      echo ""
      echo "Options:"
      echo "  --open, -o     Open HTML report in browser after generation"
      echo "  --verify, -v   Run coverage verification only (no report generation)"
      echo "  --clean, -c    Clean build directory before running tests"
      echo "  --help, -h     Show this help message"
      echo ""
      echo "Examples:"
      echo "  ./scripts/coverage.sh              # Generate coverage report"
      echo "  ./scripts/coverage.sh --open       # Generate and open report"
      echo "  ./scripts/coverage.sh --verify     # Verify coverage thresholds"
      echo "  ./scripts/coverage.sh --clean -o   # Clean, generate, and open"
      exit 0
      ;;
  esac
done

# ==============================================================================
# Step 1: Clean (옵션)
# ==============================================================================

if [ "$CLEAN_FIRST" = true ]; then
  echo ""
  echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BOLD}${CYAN}🧹 Cleaning build directory...${NC}"
  echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo ""

  ./gradlew clean

  echo ""
  echo -e "${GREEN}✅ Clean completed${NC}"
fi

# ==============================================================================
# Step 2: Run Tests & Generate Coverage Report
# ==============================================================================

if [ "$VERIFY_ONLY" = false ]; then
  echo ""
  echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BOLD}${MAGENTA}📊 Generating JaCoCo Coverage Report...${NC}"
  echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo ""

  # 테스트 실행 + 커버리지 리포트 생성
  ./gradlew test jacocoTestReport

  TEST_EXIT_CODE=$?

  if [ $TEST_EXIT_CODE -ne 0 ]; then
    echo ""
    echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}${RED}❌ Tests Failed${NC}"
    echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${YELLOW}Fix the failing tests before generating coverage report.${NC}"
    exit $TEST_EXIT_CODE
  fi

  echo ""
  echo -e "${GREEN}✅ Coverage report generated successfully${NC}"
fi

# ==============================================================================
# Step 3: Verify Coverage Thresholds
# ==============================================================================

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BOLD}${BLUE}🎯 Verifying Coverage Thresholds...${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

./gradlew jacocoTestCoverageVerification

VERIFY_EXIT_CODE=$?

if [ $VERIFY_EXIT_CODE -ne 0 ]; then
  echo ""
  echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BOLD}${RED}❌ Coverage Verification Failed${NC}"
  echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo ""
  echo -e "${YELLOW}Coverage is below the minimum threshold:${NC}"
  echo -e "  ${YELLOW}• Minimum Line Coverage: 60%${NC}"
  echo -e "  ${YELLOW}• Minimum Branch Coverage: 50%${NC}"
  echo -e "  ${YELLOW}• Minimum Class Coverage: 70%${NC}"
  echo ""
  echo -e "${CYAN}💡 Tip: Add more tests to increase coverage.${NC}"
  echo ""
else
  echo ""
  echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BOLD}${GREEN}✅ Coverage Verification Passed${NC}"
  echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo ""
fi

# ==============================================================================
# Step 4: Display Report Locations
# ==============================================================================

HTML_REPORT="build/reports/jacoco/test/html/index.html"
XML_REPORT="build/reports/jacoco/test/jacocoTestReport.xml"
CSV_REPORT="build/reports/jacoco/test/jacocoTestReport.csv"

echo ""
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BOLD}📁 Coverage Reports${NC}"
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

if [ -f "$HTML_REPORT" ]; then
  echo -e "  ${GREEN}✅ HTML Report:${NC} ${HTML_REPORT}"
else
  echo -e "  ${RED}❌ HTML Report not found${NC}"
fi

if [ -f "$XML_REPORT" ]; then
  echo -e "  ${GREEN}✅ XML Report:${NC}  ${XML_REPORT}"
else
  echo -e "  ${RED}❌ XML Report not found${NC}"
fi

if [ -f "$CSV_REPORT" ]; then
  echo -e "  ${GREEN}✅ CSV Report:${NC}  ${CSV_REPORT}"
else
  echo -e "  ${RED}❌ CSV Report not found${NC}"
fi

echo ""
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# ==============================================================================
# Step 5: Parse and Display Coverage Summary
# ==============================================================================

if [ -f "$CSV_REPORT" ]; then
  echo -e "${YELLOW}📊 Coverage Summary:${NC}"
  echo ""

  # CSV 파싱 (첫 줄 스킵, 두 번째 줄이 전체 요약)
  SUMMARY=$(sed -n '2p' "$CSV_REPORT")

  if [ -n "$SUMMARY" ]; then
    # CSV 필드: GROUP,PACKAGE,CLASS,INSTRUCTION_MISSED,INSTRUCTION_COVERED,BRANCH_MISSED,BRANCH_COVERED,LINE_MISSED,LINE_COVERED,COMPLEXITY_MISSED,COMPLEXITY_COVERED,METHOD_MISSED,METHOD_COVERED

    INSTRUCTION_MISSED=$(echo "$SUMMARY" | cut -d',' -f4)
    INSTRUCTION_COVERED=$(echo "$SUMMARY" | cut -d',' -f5)
    BRANCH_MISSED=$(echo "$SUMMARY" | cut -d',' -f6)
    BRANCH_COVERED=$(echo "$SUMMARY" | cut -d',' -f7)
    LINE_MISSED=$(echo "$SUMMARY" | cut -d',' -f8)
    LINE_COVERED=$(echo "$SUMMARY" | cut -d',' -f9)
    METHOD_MISSED=$(echo "$SUMMARY" | cut -d',' -f12)
    METHOD_COVERED=$(echo "$SUMMARY" | cut -d',' -f13)

    # 퍼센트 계산
    if [ $((INSTRUCTION_COVERED + INSTRUCTION_MISSED)) -gt 0 ]; then
      INSTRUCTION_PCT=$(awk "BEGIN {printf \"%.1f\", ($INSTRUCTION_COVERED / ($INSTRUCTION_COVERED + $INSTRUCTION_MISSED)) * 100}")
    else
      INSTRUCTION_PCT="0.0"
    fi

    if [ $((BRANCH_COVERED + BRANCH_MISSED)) -gt 0 ]; then
      BRANCH_PCT=$(awk "BEGIN {printf \"%.1f\", ($BRANCH_COVERED / ($BRANCH_COVERED + $BRANCH_MISSED)) * 100}")
    else
      BRANCH_PCT="0.0"
    fi

    if [ $((LINE_COVERED + LINE_MISSED)) -gt 0 ]; then
      LINE_PCT=$(awk "BEGIN {printf \"%.1f\", ($LINE_COVERED / ($LINE_COVERED + $LINE_MISSED)) * 100}")
    else
      LINE_PCT="0.0"
    fi

    if [ $((METHOD_COVERED + METHOD_MISSED)) -gt 0 ]; then
      METHOD_PCT=$(awk "BEGIN {printf \"%.1f\", ($METHOD_COVERED / ($METHOD_COVERED + $METHOD_MISSED)) * 100}")
    else
      METHOD_PCT="0.0"
    fi

    echo -e "  ${BOLD}Instruction Coverage:${NC} ${INSTRUCTION_PCT}% (${INSTRUCTION_COVERED}/${$((INSTRUCTION_COVERED + INSTRUCTION_MISSED))})"
    echo -e "  ${BOLD}Branch Coverage:${NC}      ${BRANCH_PCT}% (${BRANCH_COVERED}/${$((BRANCH_COVERED + BRANCH_MISSED))})"
    echo -e "  ${BOLD}Line Coverage:${NC}        ${LINE_PCT}% (${LINE_COVERED}/${$((LINE_COVERED + LINE_MISSED))})"
    echo -e "  ${BOLD}Method Coverage:${NC}      ${METHOD_PCT}% (${METHOD_COVERED}/${$((METHOD_COVERED + METHOD_MISSED))})"
    echo ""
  fi
fi

# ==============================================================================
# Step 6: Open Report (옵션)
# ==============================================================================

if [ "$OPEN_REPORT" = true ] && [ -f "$HTML_REPORT" ]; then
  echo ""
  echo -e "${GREEN}🌐 Opening HTML report in browser...${NC}"
  open "$HTML_REPORT"
fi

# ==============================================================================
# Final Message
# ==============================================================================

echo ""
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BOLD}${MAGENTA}✨ Coverage Analysis Complete!${NC}"
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${CYAN}💡 Tip: Open HTML report with:${NC}"
echo -e "     ${BOLD}./scripts/coverage.sh --open${NC}"
echo ""
echo -e "  ${CYAN}📖 View detailed report:${NC}"
echo -e "     ${BOLD}open ${HTML_REPORT}${NC}"
echo ""
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

exit $VERIFY_EXIT_CODE
