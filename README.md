# dev-tools

개인 개발 생산성과 이해를 돕는 AI 에이전트 스킬·프롬프트 저장소.

## 도구 목록

| 이름 | 용도 | 에이전트 스킬 | 웹·모바일 복붙 |
| --- | --- | --- | --- |
| **brief-html** | 설계·코드·PR·버그·방안 비교를 단일 오프라인 HTML(Stripe 톤 · Node Flow · 용어 팝오버 · 실패 추적 3문항)로 정리 | [`SKILL.md`](skills/brief-html/SKILL.md) | [`PROMPT.md`](skills/brief-html/PROMPT.md) |

## 사용법

### 1. 코딩 에이전트 자동 설치 (Claude Code · Codex · Cursor · Antigravity 등)

```bash
# 전역 설치 (모든 프로젝트에서 사용)
npx skills add jian0211/dev-tools@brief-html -g

# 현재 프로젝트에만 설치
npx skills add jian0211/dev-tools@brief-html
```

### 2. 웹·모바일 채팅 (ChatGPT · Claude · Gemini)

1. [`skills/brief-html/PROMPT.md`](skills/brief-html/PROMPT.md)를 열고 우측 상단 **Copy raw file** 버튼을 클릭한다.
2. 채팅창에 그대로 붙여넣고 분석할 코드·설계·버그·비교안을 이어서 전달한다.
3. 자주 쓴다면 Claude **Projects**, Gemini **Gems**, ChatGPT **맞춤 지침/GPTs**에 한 번만 저장해 둔다.

### 3. `npx` 없이 수동 복사

```bash
git clone --depth=1 https://github.com/jian0211/dev-tools.git /tmp/dev-tools
cp -r /tmp/dev-tools/skills/brief-html ~/.claude/skills/brief-html
```

## 디렉터리 규칙

```text
dev-tools/
├── README.md
└── skills/
    └── <tool-name>/
        ├── SKILL.md     # Agent Skills 표준 (YAML frontmatter + 지침 본문)
        └── PROMPT.md    # 웹 복붙용 (YAML frontmatter를 제외한 동일 본문)
```

- 도구 1개 = `skills/<tool-name>/` 폴더 1개로 관리한다 (`SKILL.md`의 `name:`과 폴더명을 일치시킨다).
- `SKILL.md`와 `PROMPT.md`는 같은 폴더에 두고 수정 시 함께 동기화한다.
- 스킬 외 일반 스크립트·설정은 필요할 때 루트에 별도 폴더(`scripts/`, `configs/` 등)로 추가한다.
