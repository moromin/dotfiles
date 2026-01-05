# Commit and Push Changes

変更をステージング、コミット、プッシュする。

## Arguments

- `$ARGUMENTS`: コミットメッセージ（省略時はAIが変更内容から生成）

## Workflow

### Step 1: 変更確認

1. `git status` で変更を確認
2. `git diff` でステージされていない変更を確認
3. `git diff --staged` でステージ済みの変更を確認
4. 変更がない場合は「コミットする変更がありません」と報告して終了

### Step 2: ステージング

すべての変更をステージング:

```bash
git add .
```

### Step 3: コミット

- `$ARGUMENTS`が指定されている場合: そのメッセージでコミット
- 指定されていない場合: **gh-summarizer エージェントを使用してコミットメッセージを生成**

#### gh-summarizer エージェントの呼び出し

`$ARGUMENTS`が空の場合、`gh-summarizer` エージェントを呼び出して以下を実行:
1. `git diff --staged` を分析
2. Conventional Commits形式でメッセージを生成
3. 署名を自動追加

```bash
git commit -m "<message>"
```

### Step 4: プッシュ

現在のブランチをリモートにプッシュ:

```bash
git push origin HEAD
```

## 注意事項

- 機密情報を含むファイル（.env, credentials.json等）がステージされていないか確認
- プッシュ前にリモートとの差分を確認
- コンフリクトがある場合は警告

## 使用例

```
/gh-commit-push "Fix authentication bug"
```
→ 指定したメッセージでコミット＆プッシュ

```
/gh-commit-push
```
→ AIが変更内容からコミットメッセージを生成してコミット＆プッシュ
