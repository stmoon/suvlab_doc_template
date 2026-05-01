# suvlab_doc_template
SUVLab Document Template

## Requirements

- Docker (`pandoc/extra` image)

## Usage

```
./build.sh <input.md> [-o output.pdf] [-f report|exam|paper]
```

| Option | Description | Default |
|--------|-------------|---------|
| `<input.md>` | Input Markdown file (required) | — |
| `-o` | Output PDF path | `<cwd>/<input>.pdf` |
| `-f` | Format: `report`, `exam`, `paper` | basic conversion |
| `-h` | Show help | — |

## Examples

```bash
# Basic conversion
./build.sh document.md

# Report
./build.sh example/report/report_example.md -f report -o output.pdf

# Exam
./build.sh example/exam/exam_example.md -f exam -o output.pdf

# Paper (IEEE) — bibliography.bib/.csl in same dir are applied automatically
./build.sh example/paper/paper_example.md -f paper -o output.pdf
```
