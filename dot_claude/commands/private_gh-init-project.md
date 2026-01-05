# Initialize Git Project

新しいGitプロジェクトを初期化し、GitHubリポジトリを作成してリモート接続する。

## Arguments

- `$ARGUMENTS`: リポジトリ名（省略時はカレントディレクトリ名を使用）

## Workflow

### Step 1: 事前確認

1. カレントディレクトリに `.git` が存在するか確認
   - 存在する場合: 「既にgitリポジトリが初期化されています。続行しますか？」と確認
2. `origin` リモートが既に設定されているか確認
   - 設定されている場合: 警告を表示して処理を中断

### Step 2: Git初期化

既存の `.git` がない場合のみ実行:

```bash
git init
```

### Step 3: GitHubリポジトリ作成

`gh repo create` でリポジトリを作成し、リモートを追加:

```bash
gh repo create <repo-name> --private --source=. --remote=origin
```

- `<repo-name>`: `$ARGUMENTS`で指定された名前、または現在のディレクトリ名
- `--private`: デフォルトで非公開
- `--source=.`: 現在のディレクトリをソースとして使用
- `--remote=origin`: originとしてリモート追加

### Step 4: 初回コミット＆プッシュ（確認後）

ユーザーに「初回コミット＆プッシュを行いますか？」と確認し、承諾された場合のみ実行:

```bash
git add .
git commit -m "Initial commit"
git push -u origin main
```

## 注意事項

- `gh` コマンドの認証が必要（未認証の場合は `gh auth login` を案内）
- `--public` オプションを指定すれば公開リポジトリとして作成可能

## 使用例

```
/init-project my-new-app
```
→ `my-new-app` という名前でGitHubリポジトリを作成

```
/init-project
```
→ カレントディレクトリ名でGitHubリポジトリを作成
