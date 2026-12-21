# dev-tools

AI 코딩 에이전트와 함께 개발할 때 쓰는 **워크프로세스 · 스킬 · 폼 · 설정**을 모아 둔 개인 저장소입니다.
요건 정의부터 배포 후 회고까지 6단계 · 세부 스텝 51개를 기준으로 정리하고, 스텝마다 필요한 도구를 붙여 갑니다.

- 스킬은 공개 표준 `SKILL.md` 형식이라 Claude Code · Codex · Cursor 등 여러 도구에서 씁니다.
- 더 나은 방법이 나오면 시험해 보고 교체합니다.

## 어디서부터 보나

| 보고 싶은 것 | 위치 |
|---|---|
| 전체 흐름(6단계 · 세부 스텝 지도) | [`workflow/README.md`](workflow/README.md) |
| 스텝 하나의 상세(목적 · 입력 → 산출물 · 넘어가는 기준 · 흔한 실수) | [`workflow/steps/`](workflow/steps/) |
| 이 저장소를 어떻게 키워 갈지 | [`docs/plan.md`](docs/plan.md) |

## 포함 도구

| 이름 | 종류 | 단계 · 스텝 | 상태 | 설명 |
|---|---|---|---|---|
| [`spec-interview`](skills/spec-interview/SKILL.md) | 스킬 | 1. 요건 정의 · 1-4 → 1-5 | trial | 질문으로 모호함을 없애고 `spec.md` 로 정리 |
| [`verify-before-done`](skills/verify-before-done/SKILL.md) | 스킬 | 3. 구현 · 3-6 | trial | 「완료」라고 말하기 전에 검사를 실제로 돌리고 출력으로 증명 |
| [`stop-checks`](configs/claude-code/stop-checks/README.md) | 설정 (Claude Code) | 3. 구현 · 3-6 | trial | 검사가 통과해야만 작업을 끝낼 수 있게 강제하는 Stop hook |
| [`finding-verifier`](skills/finding-verifier/SKILL.md) | 스킬 | 4. 리뷰 · 4-4 | trial | 리뷰 지적이 진짜인지 하나씩 확인하고 남은 것만 심각도순으로 |
| [`brief-html`](skills/brief-html/SKILL.md) | 스킬 | 공통 (설명 · 이해) | stable | 설계 · 코드 · PR · 버그를 오프라인 HTML 한 장으로 정리 |

- **상태**: `trial` = 시험 중(실제 작업에 써 보는 중), `stable` = 계속 쓰는 중.

## 설치

### 스킬 (여러 도구 공통)

[`npx skills`](https://github.com/vercel-labs/skills) 가 도구마다 다른 스킬 폴더에 연결해 줍니다.

```bash
# 목록에서 골라 설치
npx skills add jian0211/dev-tools

# 스킬 하나만 전역 설치
npx skills add jian0211/dev-tools --skill spec-interview -g
```

### 설정 (도구별)

hook 같은 설정은 도구마다 방식이 달라 설치기가 깔아 주지 않습니다. `configs/<도구>/<이름>/README.md` 의 안내대로 넣습니다.

## 구조

```text
dev-tools/
├── workflow/            # 사람이 읽는 워크프로세스
│   ├── README.md        # 흐름 지도
│   └── steps/           # 스텝 카드 (번호-이름.md)
├── skills/<이름>/       # 에이전트가 실행하는 스킬
│   ├── SKILL.md
│   └── references/      # 선택: 폼 · 예시
├── configs/<도구>/      # 도구별 강제 장치 (hook 등)
└── docs/plan.md         # 저장소 계획 · 결정 이력
```

## 규칙

- **공개 저장소입니다.** 회사 코드 · 도메인 · 내부 규칙 · 내부 URL 은 넣지 않습니다.
- **스킬은 직접 씁니다.** 유명 스킬은 「하는 일」만 참고하고 문장은 새로 씁니다. 참고한 원본과 그때의 커밋은 frontmatter `metadata.inspired-by` 에 남깁니다.
- **1스킬 = 1폴더**: 폴더 이름과 `SKILL.md` 의 `name:` 을 소문자 kebab-case 로 맞춥니다. 이름은 스텝 번호가 아니라 하는 일로 짓습니다.
- **스텝 카드와 연결**: 스킬을 추가하면 해당 스텝 카드의 「쓰는 도구」 칸과 위 표를 함께 고칩니다.
