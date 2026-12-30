# dev-tools

**日本語** | [한국어](README.ko.md)

個人開発のワークフローで繰り返し使う AI エージェント用スキルとプロンプトを管理するリポジトリです。  
各ツールは **コーディングエージェントへの自動インストール（`SKILL.md`）** と **Web・モバイルチャットへのコピペ利用（`PROMPT.md`）** の両方に対応しています。

## 収録ツール

### スキル (`skills/`)

| 名前 | 概要 | エージェント用 | チャット用 |
| --- | --- | --- | --- |
| `brief-html` | 設計・コード・PR・バグ原因・比較案を単一オフライン HTML（フロー図・用語ポップオーバー・理解確認クイズ）で整理 | [`SKILL.md`](skills/brief-html/SKILL.md) | [`PROMPT.md`](skills/brief-html/PROMPT.md) |

### プラグイン (`plugins/`)

| 名前 | 概要 | Antigravity プラグイン | チャット / Gem 用 |
| --- | --- | --- | --- |
| `thirdlens` | 個人メタ認知（Knowledge · Monitoring · Control）成長観測室エージェント（Google Drive 記憶連携対応） | [`plugins/thirdlens`](plugins/thirdlens/README.md) | [`PROMPT.md`](plugins/thirdlens/PROMPT.md) |

## 使い方

### 1. コーディングエージェントへ自動インストール（Claude Code・Codex・Cursor・Antigravity など）

```bash
# リポジトリ内のスキルから選んでインストール
npx skills add jian0211/dev-tools

# 特定のスキルだけグローバル（-g）にインストール（例: brief-html）
npx skills add jian0211/dev-tools@<skill-name> -g
```

### 2. Antigravity プラグインのインストール (`plugins/`)

```bash
git clone --depth=1 https://github.com/jian0211/dev-tools.git /tmp/dev-tools
agy plugin validate /tmp/dev-tools/plugins/thirdlens
agy plugin install /tmp/dev-tools/plugins/thirdlens
```

### 3. Web・モバイルチャット（ChatGPT・Claude・Gemini）

1. 使いたいツールの `skills/<skill-name>/PROMPT.md` または `plugins/<plugin-name>/PROMPT.md` を開き、**Copy raw file** をクリックします。
2. チャット欄にそのまま貼り付け、対象となるコードや設計などを続けて入力します。
3. 頻繁に使う場合は、Claude **Projects**・Gemini **Gems**・ChatGPT **カスタム指示 / GPTs** に登録しておくと便利です。

### 4. `npx` を使わず手動コピーする場合

```bash
git clone --depth=1 https://github.com/jian0211/dev-tools.git /tmp/dev-tools
cp -r /tmp/dev-tools/skills/<skill-name> ~/.claude/skills/<skill-name>
```

## ディレクトリ構成と追加ルール

```text
dev-tools/
├── README.md              # 日本語（メイン）
├── README.ko.md           # 한국어
├── skills/
│   └── <skill-name>/
│       ├── SKILL.md       # Agent Skills 標準（YAML frontmatter + 指示本文）
│       ├── PROMPT.md      # チャット貼り付け用（YAML frontmatter を除いた同一本文）
│       └── references/    # 任意：参考テンプレートやサンプルファイル
└── plugins/
    └── <plugin-name>/
        ├── plugin.json    # Antigravity プラグインマニフェスト
        ├── README.md      # インストール・利用ガイド
        ├── PROMPT.md      # Gemini Gem・Web チャット貼り付け用
        └── agents/        # カスタムエージェント定義
```

- **1ツール = 1フォルダ**：フォルダ名と `SKILL.md` / `plugin.json` の `name` フィールドを小文字のケバブケース（`kebab-case`）で一致させます。
- **同期ルール**：同じフォルダ内の `SKILL.md`（または `agents/*.md`）と `PROMPT.md` は更新時に内容を揃えます。
- **スキル以外のツール**：一般的なスクリプトや設定を追加する場合は、ルート直下に専用フォルダ（`plugins/`、`scripts/`、`configs/` など）を設けます。
