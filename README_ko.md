# MindReader Harness: 개떡같이 말해도 찰떡같이 알아듣는 AI 🧠✨

> *"개떡같이 말해도 찰떡같이 알아듣는다... 모호한 프롬프트(개떡)를 입력해도 완벽한 프로덕션 코드(찰떡)로 바꾸어 드립니다."*

**MindReader Harness**는 현대 AI 코딩 툴(Claude, Cursor, Codex, Antigravity 등)을 위한 플러그인 스타일의 에이전트 확장 스킬 프레임워크입니다. 개발자의 모호하고 추상적인 요구사항을 실시간으로 가로채, 자율적으로 완성도 높은 프로덕션 수준의 코드로 변환하거나 명확한 핵심 질문을 통해 완벽한 결과물을 보장합니다.

---

## 🌍 문화권별 핵심 컨셉

이 스킬은 상세한 기획서 없이도 맥락을 짚어내고 문제를 해결하는 동양과 서양의 통찰을 담고 있습니다:
- **한국어:** *"개떡같이 말해도 찰떡같이 알아듣는다"* — 대충 던진 아이디어도 프로덕션 급 아키텍처로 빌드업합니다.
- **English:** *"A word to the wise is sufficient"* (현명한 자에게는 한 마디면 충분하다) — 불필요한 설명을 생략하고 핵심 의도를 꿰뚫어 봅니다.
- **Spanish:** *"A buen entendedor, pocas palabras bastan"* (이해력이 좋은 사람에게는 적은 말로도 충분하다) — 컨텍스트의 여백을 스스로 메웁니다.

---

## 🛠️ 작동 아키텍처

MindReader는 프롬프트를 분석하여 두 개의 전문 서브에이전트로 분기시킵니다:

```mermaid
graph TD
    User([모호한 프롬프트]) --> Orchestrator{MindReader Orchestrator}
    Orchestrator -- "/auto" 또는 낮은 컨텍스트 밀도 --> Filler[Context Filler 에이전트]
    Orchestrator -- "/ask" 또는 심한 모호성 --> Interviewer[Requirement Interviewer]
    Filler --> ProductionCode[🧠 자율 보완된 프로덕션 코드]
    Interviewer --> ClarifyingQuestions[🔍 빌드업 인터뷰 - 최대 3문항]
```

### 1. 자율 채움 에이전트 (Context Filler - `/auto` 모드)
빠른 구현과 AI의 합리적인 아키텍처 결정을 신뢰할 때 사용합니다. 다음 요소를 자율적으로 메워줍니다:
- 기술 스택 최적화 및 조율
- 예외 처리 및 에지 케이스 방어 코드
- 시스템 로그 및 디버깅용 모니터링 코드
- **출력 포맷:** `🧠 AI의 자율 해석 및 보완점` + `💻 완성된 프로덕션 레벨 코드`

### 2. 요구사항 인터뷰어 에이전트 (Requirement Interviewer - `/ask` 모드)
의도가 지나치게 모호하여 자율 구현 시 오차가 발생할 위험이 클 때 사용합니다:
- 핵심 질문을 **최대 3개**로 강력히 제한하여 개발자의 피로도를 최소화합니다.
- 개발자가 마우스나 키보드로 쉽게 고를 수 있는 객관식 예시나 예제를 함께 제시합니다.
- **출력 포맷:** `🔍 현재 요구사항 분석` + `❓ 찰떡 코딩을 위한 3가지 핵심 질문`

---

## 🚀 디렉토리 구조

```text
├── README.md                          # 영문 사용자 가이드
├── README_ko.md                       # 본 파일 (한국어 가이드)
├── README_es.md                       # 스페인어 사용자 가이드
└── .mindreader/
    ├── install.sh                     # 멀티 툴 연동용 설치 스크립트
    ├── test_harness.py                # 로컬 에뮬레이션 테스트 도구
    ├── agents/
    │   ├── context-filler.md          # 자율 채움 모드 에이전트 계약서
    │   └── requirement-interviewer.md # 빌드업 인터뷰 모드 에이전트 계약서
    └── skills/
        └── mindreader-orchestrator.md    # 프롬프트 인터셉트 및 라우터 정의
```

---

## 💻 설치 및 적용 방법

로컬 프로젝트 환경에 MindReader 스킬을 연동하려면 아래 명령을 실행하십시오:

```bash
chmod +x .mindreader/install.sh
./.mindreader/install.sh
```

설치 스크립트는 현재 디렉토리 내에 있는 AI 코딩 툴 설정 디렉토리(`.claude/`, `.cursorrules`, `.codex/` 등)를 스캔하여 오케스트레이터의 라우팅 명령어를 자동으로 추가/연동합니다.

---

## 🧪 동작 시뮬레이션 및 테스트

실제 IDE 플러그인으로 동작하기 전에 터미널 환경에서 가상으로 룰 테스트를 수행할 수 있습니다:

```bash
python3 .mindreader/test_harness.py
```

이 테스트 하네스를 통해 아래와 같은 프롬프트가 각 에이전트로 정상 라우팅되는지 확인 가능합니다:
- `React 로그인 화면 만들어줘 /auto`
- `결제 모듈 개발해줘 /ask`
- `간단한 파이썬 카운터` (플래그가 없을 경우, 프롬프트 밀도를 분석해 자동 라우팅)
