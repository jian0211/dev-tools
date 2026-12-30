# thirdlens Plugin

개인의 메타인지(`Knowledge · Monitoring · Control`)가 일상 속에서 실제로 성장하도록 돕는 **관측실 에이전트 플러그인**입니다.

- **4가지 모드:** 결정 전 점검(`pre_decision`) · 흔들림 복기(`debrief`) · AI 협업 점검(`ai_check`) · 예측 결과 회수(`outcome_checkin`)
- **핵심 원칙:** 선판단 게이트, 5대 상태 적응형 개입(감정 과열·과소확신 시 반박 0% 잠금), 잔소리 금지(No-Nagging), 1장 종료 카드
- **기억장 연동:** Antigravity 환경에서는 Google Drive의 `thirdlens-memory` 폴더(`self-model.md`, `playbook.md`, `predictions.md`)를 자동 탐색해 읽고, 사용자 승인 후에만 업데이트합니다.

---

## 1. Antigravity 플러그인으로 설치 (Desktop App · CLI · Web · Mobile)

```bash
git clone https://github.com/jian0211/dev-tools.git
cd dev-tools

# 매니페스트 및 구성 검증
agy plugin validate ./plugins/thirdlens

# 로컬 Antigravity 환경에 전역 설치
agy plugin install ./plugins/thirdlens
```

설치 후 Antigravity 앱의 에이전트 선택기 또는 CLI(`/agents`, `agy --agent thirdlens`)에서 **`thirdlens`**를 선택해 대화를 시작할 수 있습니다.
*(Google Drive 기억장 자동 연동을 사용하려면 Antigravity에서 공식 `gdrive` 플러그인이 연결되어 있어야 합니다.)*

---

## 2. 일반 Gemini 데스크탑 / 웹 / 모바일 앱에서 사용 (Gemini Gem)

1. [`PROMPT.md`](PROMPT.md)를 열어 전체 내용을 복사합니다.
2. Gemini 앱의 **Gem 만들기** 지침에 그대로 붙여넣고 저장합니다.
3. 텍스트 대화뿐 아니라 음성 대화(Live)에서도 동일한 3+1 모드로 활용할 수 있습니다.
