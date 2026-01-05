---
name: daily-vocab-builder
description: DailyNotesから英語フレーズを抽出してVocabulary Listを作成するスキル。100_DailyNotes/にある「english:」プレフィックス付きのメモを検索し、各フレーズを翻訳・分析して「英語、日本語、使用例、類義語、対義語、CEFR level」の表にまとめる。Use when: 「英語フレーズをまとめて」「Vocabulary Listを作って」「englishメモを表にして」などDailyNotesからの英語学習用語彙リスト作成を求められたとき。 (user)
---

# Daily Vocab Builder

DailyNotesの「english:」プレフィックス付きメモからVocabulary Listを作成する。

## Workflow

### Step 1: Extract Phrases

Search for English phrases in DailyNotes using grep:

```bash
grep -rh "english:" 100_DailyNotes/ | sed 's/.*english://'
```

Or use Grep tool:
- Pattern: `english:`
- Path: `100_DailyNotes/`

### Step 2: Build Vocabulary Table

For each extracted phrase:

1. **Identify the phrase** - Extract the English expression or Japanese phrase to translate
2. **Translate** - Provide English ↔ Japanese translation
3. **Create example** - Write a natural usage example sentence
4. **Find synonyms** - List 2-3 similar expressions
5. **Find antonyms** - List opposite expressions (if applicable, otherwise "-")
6. **Assess CEFR level** - Determine level based on [references/cefr-levels.md](references/cefr-levels.md)

### Step 3: Output Format

Generate Markdown table:

```markdown
| English | 日本語 | 使用例 | 類義語 | 対義語 | CEFR |
|---------|--------|--------|--------|--------|------|
| phrase  | 翻訳   | Example sentence using the phrase. | syn1, syn2 | ant1 | B2 |
```

## Output Example

| English | 日本語 | 使用例 | 類義語 | 対義語 | CEFR |
|---------|--------|--------|--------|--------|------|
| bear in mind | 心に留めておく | Bear in mind that the deadline is tomorrow. | keep in mind, remember | forget, overlook | B2 |
| come in handy | 役に立つ | This tool will come in handy later. | be useful, prove helpful | be useless | B1 |

## Notes

- If the memo is in Japanese (phrase user wanted to say), translate to English first
- For idioms and phrasal verbs, explain the meaning clearly
- CEFR levels: See [references/cefr-levels.md](references/cefr-levels.md) for classification criteria
