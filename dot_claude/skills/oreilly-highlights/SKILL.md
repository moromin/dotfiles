---
name: oreilly-highlights
description: O'Reilly Learning Platform highlights CSV to Markdown converter. Parse O'Reilly annotation export CSV files and generate organized Markdown notes with chapter grouping. Use when user wants to convert O'Reilly highlights/annotations to Markdown, import O'Reilly notes to Obsidian, or organize book highlights from O'Reilly.
---

# O'Reilly Highlights Converter

Convert O'Reilly Learning Platform highlight exports to organized Markdown files.

## Workflow

### Step 1: Preprocess CSV (reduce columns)

Remove unnecessary columns to minimize context usage:

```bash
python3 scripts/preprocess_csv.py <input_csv> [output_dir]
```

- Input: Original O'Reilly CSV (9 columns)
- Output: Per-book CSVs with 3 columns only (Chapter Title, Highlight, Personal Note)
- Book Title becomes the filename

### Step 2: Read cleaned CSV and summarize

Read the cleaned CSV file and create summaries grouped by chapter.

### Step 3: Generate Markdown

Create Markdown with:
- Chapter headings
- Highlights as blockquotes
- Personal notes if present
- AI-generated chapter summaries

### Step 4: Cleanup

After Markdown generation is complete, delete temporary files:
- Original O'Reilly CSV file
- Preprocessed CSV file(s)

Ask user for confirmation before deleting.

## Output Format

```markdown
# Book Title

## Chapter Title

### Summary
[AI-generated summary of key points]

### Highlights
> Highlight 1

> Highlight 2
📝 Note: Personal note here
```
