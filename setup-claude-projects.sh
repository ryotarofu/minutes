#!/bin/bash
# ============================================
# Claude Code プロジェクト管理ディレクトリ セットアップスクリプト
# ============================================
# 使い方: デスクトップの Claude フォルダ内で実行してください
#   cd ~/Desktop/Claude && bash setup-claude-projects.sh
# ============================================

set -e

BASE_DIR="$(pwd)"

echo "🔧 Claude Code プロジェクト管理ディレクトリを作成します..."
echo "   場所: $BASE_DIR"
echo ""

# ============================================
# 1. ルートレベルの構成
# ============================================

# projects/ ディレクトリ（各プロジェクトを格納）
mkdir -p projects

# shared/ ディレクトリ（プロジェクト横断の共有リソース）
mkdir -p shared/prompts
mkdir -p shared/snippets

# ルートの .claude/ 設定
mkdir -p .claude

# ============================================
# 2. サンプルプロジェクト: web-app
# ============================================
echo "📁 web-app プロジェクトを作成中..."
mkdir -p projects/web-app/{src,public,tests}
mkdir -p projects/web-app/.claude

cat > projects/web-app/CLAUDE.md << 'PROJ_EOF'
# Web App プロジェクト

## プロジェクト概要
- フロントエンドWebアプリケーション
- 技術スタック: （ここに記載 例: Next.js, React, TypeScript）

## コーディング規約
- TypeScriptを使用し、`any`型は避ける
- コンポーネントは関数コンポーネントで記述する
- CSS Modulesまたはtailwindを使用する

## ディレクトリ構成
```
src/          - ソースコード
public/       - 静的ファイル
tests/        - テストコード
```

## コマンド
- `npm run dev` - 開発サーバー起動
- `npm run build` - ビルド
- `npm test` - テスト実行

## 注意事項
- 環境変数は `.env.local` に記載（コミットしない）
- APIキーをハードコードしない
PROJ_EOF

cat > projects/web-app/.claude/settings.json << 'SETTINGS_EOF'
{
  "permissions": {
    "allow": [],
    "deny": []
  }
}
SETTINGS_EOF

# ============================================
# 3. サンプルプロジェクト: api-server
# ============================================
echo "📁 api-server プロジェクトを作成中..."
mkdir -p projects/api-server/{src,tests,docs}
mkdir -p projects/api-server/.claude

cat > projects/api-server/CLAUDE.md << 'PROJ_EOF'
# API Server プロジェクト

## プロジェクト概要
- バックエンドAPIサーバー
- 技術スタック: （ここに記載 例: Node.js/Express, Python/FastAPI）

## コーディング規約
- エラーハンドリングを必ず実装する
- APIレスポンスは統一フォーマットで返す
- ログは構造化ログ（JSON形式）を使用

## ディレクトリ構成
```
src/          - ソースコード
tests/        - テストコード
docs/         - APIドキュメント
```

## コマンド
- `npm run dev` - 開発サーバー起動（ホットリロード）
- `npm run build` - ビルド
- `npm test` - テスト実行

## データベース
- マイグレーションは `src/migrations/` に配置
- シード データは `src/seeds/` に配置

## 注意事項
- 認証にはJWTを使用
- レート制限を必ず設定する
- 環境変数は `.env` に記載（コミットしない）
PROJ_EOF

cat > projects/api-server/.claude/settings.json << 'SETTINGS_EOF'
{
  "permissions": {
    "allow": [],
    "deny": []
  }
}
SETTINGS_EOF

# ============================================
# 4. サンプルプロジェクト: scripts
# ============================================
echo "📁 scripts プロジェクトを作成中..."
mkdir -p projects/scripts/{python,shell,data}
mkdir -p projects/scripts/.claude

cat > projects/scripts/CLAUDE.md << 'PROJ_EOF'
# Scripts & Tools プロジェクト

## プロジェクト概要
- ユーティリティスクリプト・自動化ツール集
- 言語: Python, Shell, Node.js など

## コーディング規約
- スクリプトの先頭に使い方コメントを記載する
- 引数のバリデーションを必ず行う
- エラー時は分かりやすいメッセージを出力する

## ディレクトリ構成
```
python/       - Pythonスクリプト
shell/        - シェルスクリプト
data/         - データファイル・設定ファイル
```

## 実行方法
- Python: `python python/script_name.py`
- Shell: `bash shell/script_name.sh`

## 注意事項
- 破壊的操作を行うスクリプトには確認プロンプトを入れる
- 外部APIを使う場合はリトライ処理を実装する
PROJ_EOF

cat > projects/scripts/.claude/settings.json << 'SETTINGS_EOF'
{
  "permissions": {
    "allow": [],
    "deny": []
  }
}
SETTINGS_EOF

# ============================================
# 5. ルートの CLAUDE.md（グローバル設定）
# ============================================
echo "📝 グローバル CLAUDE.md を作成中..."

cat > CLAUDE.md << 'ROOT_EOF'
# Claude Code グローバル設定

このファイルは全プロジェクト共通のルールです。
各プロジェクトの CLAUDE.md がプロジェクト固有のルールを定義します。

## 共通ルール

### コーディング全般
- コードにはコメントを適切に付ける（日本語OK）
- 変数名・関数名は意味のある英語名にする
- マジックナンバーは定数として定義する
- 不要なコードは削除し、コメントアウトで残さない

### Git 運用
- コミットメッセージは日本語で、変更内容が分かるように書く
- 1つのコミットには1つの論理的変更のみ含める
- `.env`, `node_modules/`, `__pycache__/` はコミットしない

### セキュリティ
- APIキー・シークレットはハードコードしない
- ユーザー入力は必ずバリデーションする
- SQLインジェクション・XSS対策を意識する

## プロジェクト構成

```
Claude/
├── CLAUDE.md                  ← このファイル（グローバル設定）
├── .claude/
│   └── settings.json          ← グローバル設定
├── projects/
│   ├── web-app/               ← Webアプリプロジェクト
│   │   ├── CLAUDE.md          ← プロジェクト固有の設定
│   │   ├── .claude/
│   │   │   └── settings.json
│   │   └── src/
│   ├── api-server/            ← APIサーバープロジェクト
│   │   ├── CLAUDE.md
│   │   ├── .claude/
│   │   │   └── settings.json
│   │   └── src/
│   └── scripts/               ← スクリプト・ツール集
│       ├── CLAUDE.md
│       ├── .claude/
│       │   └── settings.json
│       └── python/, shell/
└── shared/
    ├── prompts/               ← 共有プロンプトテンプレート
    └── snippets/              ← 共有コードスニペット
```

## 使い方
1. 新しいプロジェクトを始める時は `projects/` 内にフォルダを作成
2. プロジェクトフォルダ内に `CLAUDE.md` を作成し、プロジェクト固有ルールを記載
3. Claude Code はそのフォルダで起動: `cd projects/my-project && claude`
4. Claude Code はルートの CLAUDE.md → プロジェクトの CLAUDE.md の順で読み込む
ROOT_EOF

# ============================================
# 6. グローバル .claude/settings.json
# ============================================
cat > .claude/settings.json << 'SETTINGS_EOF'
{
  "permissions": {
    "allow": [],
    "deny": []
  }
}
SETTINGS_EOF

# ============================================
# 7. 共有リソースのテンプレート
# ============================================
echo "📝 共有テンプレートを作成中..."

cat > shared/prompts/code-review.md << 'PROMPT_EOF'
# コードレビュープロンプト

以下の観点でコードをレビューしてください:

1. **バグの可能性**: エッジケースや例外処理の漏れ
2. **パフォーマンス**: 不要なループ、メモリリーク
3. **可読性**: 変数名、関数名、コメント
4. **セキュリティ**: 入力バリデーション、認証・認可
5. **テスト**: テストカバレッジ、境界値テスト
PROMPT_EOF

cat > shared/prompts/new-feature.md << 'PROMPT_EOF'
# 新機能実装プロンプト

新機能を実装する際は、以下の手順で進めてください:

1. 要件の確認と質問
2. 設計案の提示（複数パターン）
3. ユーザーの選択を受けて実装
4. テストコードの作成
5. ドキュメントの更新
PROMPT_EOF

cat > shared/snippets/README.md << 'SNIPPET_EOF'
# 共有スニペット

プロジェクト横断で再利用するコードスニペットをここに配置します。

## 使い方
各スニペットファイルには用途と使い方を記載してください。
SNIPPET_EOF

# ============================================
# 8. 新規プロジェクト作成用テンプレート
# ============================================
echo "📝 プロジェクトテンプレートを作成中..."
mkdir -p projects/_template/{src,tests}
mkdir -p projects/_template/.claude

cat > projects/_template/CLAUDE.md << 'TMPL_EOF'
# [プロジェクト名]

## プロジェクト概要
- （プロジェクトの説明を記載）
- 技術スタック: （使用する技術を記載）

## コーディング規約
- （プロジェクト固有のルールを記載）

## ディレクトリ構成
```
src/          - ソースコード
tests/        - テストコード
```

## コマンド
- （よく使うコマンドを記載）

## 注意事項
- （特に気をつけることを記載）
TMPL_EOF

cat > projects/_template/.claude/settings.json << 'SETTINGS_EOF'
{
  "permissions": {
    "allow": [],
    "deny": []
  }
}
SETTINGS_EOF

cat > projects/_template/README.md << 'README_EOF'
# プロジェクト名

## セットアップ

## 使い方

README_EOF

# ============================================
# 完了
# ============================================
echo ""
echo "✅ セットアップ完了！"
echo ""
echo "📂 作成されたディレクトリ構成:"
find . -not -path '*/\.*' -not -name 'setup-claude-projects.sh' | head -40 | sed 's/^/   /'
echo ""
echo "🚀 使い方:"
echo "   1. 各プロジェクトフォルダに cd して claude を起動"
echo "      例: cd projects/web-app && claude"
echo "   2. 新プロジェクトは projects/_template をコピー"
echo "      例: cp -r projects/_template projects/my-new-project"
echo "   3. CLAUDE.md を編集してプロジェクト固有のルールを設定"
echo ""
