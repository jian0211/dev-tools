# dev-tools

[日本語](README.md) | **한국어**

개인 개발 워크플로에서 반복 사용하는 AI 에이전트 스킬과 프롬프트를 관리하는 저장소입니다.  
모든 도구는 **코딩 에이전트 자동 설치(`SKILL.md`)**와 **웹·모바일 채팅 복붙(`PROMPT.md`)**을 한 폴더에서 함께 지원합니다.

## 포함 도구

### 스킬 (`skills/`)

| 이름 | 설명 | 에이전트 스킬 | 웹 복붙 |
| --- | --- | --- | --- |
| `brief-html` | 복잡한 설계·코드·PR·버그·방안 비교를 단일 오프라인 HTML(흐름도 · 용어 팝오버 · 이해 점검)로 정리 | [`SKILL.md`](skills/brief-html/SKILL.md) | [`PROMPT.md`](skills/brief-html/PROMPT.md) |

### 플러그인 (`plugins/`)

| 이름 | 설명 | Antigravity 플러그인 | 웹 · Gem 복붙 |
| --- | --- | --- | --- |
| `thirdlens` | 개인 메타인지(Knowledge · Monitoring · Control) 성장 관측실 에이전트 (Google Drive 기억장 연동) | [`plugins/thirdlens`](plugins/thirdlens/README.md) | [`PROMPT.md`](plugins/thirdlens/PROMPT.md) |

## 사용법

### 1. 코딩 에이전트 자동 설치 (Claude Code · Codex · Cursor · Antigravity 등)

```bash
# 저장소 내 스킬 목록에서 골라 설치
npx skills add jian0211/dev-tools

# 특정 스킬 하나만 전역(-g) 설치 (예: brief-html)
npx skills add jian0211/dev-tools@<skill-name> -g
```

### 2. Antigravity 플러그인 설치 (`plugins/`)

```bash
git clone --depth=1 https://github.com/jian0211/dev-tools.git /tmp/dev-tools
agy plugin validate /tmp/dev-tools/plugins/thirdlens
agy plugin install /tmp/dev-tools/plugins/thirdlens
```

### 3. 웹·모바일 채팅 (ChatGPT · Claude · Gemini)

1. 사용할 도구의 `skills/<skill-name>/PROMPT.md` 또는 `plugins/<plugin-name>/PROMPT.md`를 열고 **Copy raw file**을 클릭합니다.
2. 채팅창에 그대로 붙여넣고 작업할 내용을 이어서 전달합니다.
3. 자주 쓰는 도구는 Claude **Projects**, Gemini **Gems**, ChatGPT **맞춤 지침/GPTs**에 한 번만 저장해 두면 편리합니다.

### 4. `npx` 없이 수동 복사

```bash
git clone --depth=1 https://github.com/jian0211/dev-tools.git /tmp/dev-tools
cp -r /tmp/dev-tools/skills/<skill-name> ~/.claude/skills/<skill-name>
```

## 디렉터리 구조 및 추가 규칙

```text
dev-tools/
├── README.md              # 日本語（メイン）
├── README.ko.md           # 한국어
├── skills/
│   └── <skill-name>/
│       ├── SKILL.md       # Agent Skills 표준 (YAML frontmatter + 지침 본문)
│       ├── PROMPT.md      # 웹 복붙용 (YAML frontmatter를 제외한 동일 본문)
│       └── references/    # 선택: 참고 템플릿·예시 파일
└── plugins/
    └── <plugin-name>/
        ├── plugin.json    # Antigravity 플러그인 매니페스트
        ├── README.md      # 설치·사용 가이드
        ├── PROMPT.md      # Gemini Gem·웹 채팅 복붙용
        └── agents/        # 맞춤 에이전트 정의
```

- **1도구 = 1폴더**: 폴더명과 `SKILL.md` / `plugin.json`의 `name` 필드를 소문자 케밥 케이스(`kebab-case`)로 일치시킵니다.
- **동기화**: 같은 폴더의 `SKILL.md`(또는 `agents/*.md`)와 `PROMPT.md`는 수정 시 함께 맞춥니다.
- **비-스킬 도구**: 일반 스크립트·설정이 필요해지면 루트에 별도 폴더(`plugins/`, `scripts/`, `configs/` 등)로 추가합니다.
