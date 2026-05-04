#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
IMAGE="pandoc-suvlab"
FONT_CACHE_VOL="pandoc-suvlab-fonts"

usage() {
  echo "Usage: $0 [input.md] -o [output.pdf] -f [report/exam/paper]"
  echo ""
  echo "Options:"
  echo "  -o  Output file (default: <current_dir>/<input_basename>.pdf)"
  echo "  -f  Format: report, exam, paper (omit for basic conversion)"
  echo "  -h  Show this help"
  exit 1
}

ensure_image() {
  if ! docker image inspect "$IMAGE" > /dev/null 2>&1; then
    echo "[build] Building custom image (first run only)..."
    docker build -t "$IMAGE" - <<'DOCKERFILE'
FROM pandoc/extra
RUN tlmgr install etoc
DOCKERFILE
  fi
}

OUTPUT=""
FORMAT=""

while [[ $# -gt 0 ]]; do
  case $1 in
    -o) OUTPUT="$2"; shift 2 ;;
    -f) FORMAT="$2"; shift 2 ;;
    -h|--help) usage ;;
    -*) echo "Unknown option: $1"; usage ;;
    *) INPUT="$1"; shift ;;
  esac
done

if [ -z "$INPUT" ]; then
  echo "Error: input file required"
  usage
fi

if [ ! -f "$INPUT" ]; then
  echo "Error: input file not found: $INPUT"
  exit 1
fi

if [ -n "$FORMAT" ]; then
  case "$FORMAT" in
    report|exam|paper) ;;
    *) echo "Error: invalid format '$FORMAT' (must be report, exam, or paper)"; exit 1 ;;
  esac
fi

# Resolve absolute paths (req 1: input dir as working base)
INPUT_ABS="$(cd "$(dirname "$INPUT")" && pwd)/$(basename "$INPUT")"
INPUT_DIR="$(dirname "$INPUT_ABS")"
INPUT_FILE="$(basename "$INPUT_ABS")"

# Output defaults to CWD (req 2)
CWD="$(pwd)"
if [ -z "$OUTPUT" ]; then
  OUTPUT_ABS="${CWD}/${INPUT_FILE%.md}.pdf"
elif [[ "$OUTPUT" != /* ]]; then
  OUTPUT_ABS="${CWD}/${OUTPUT}"
else
  OUTPUT_ABS="$OUTPUT"
fi

OUTPUT_DIR="$(dirname "$OUTPUT_ABS")"
OUTPUT_FILE="$(basename "$OUTPUT_ABS")"
mkdir -p "$OUTPUT_DIR"

if [ "$INPUT_DIR" = "$OUTPUT_DIR" ]; then
  OUTPUT_CONTAINER="/data/${OUTPUT_FILE}"
else
  OUTPUT_CONTAINER="/output/${OUTPUT_FILE}"
fi

# Build configuration — set by setup_* functions below
TEMPLATE=""
PDF_ENGINE=""
EXTRA_VOLUMES=()
EXTRA_ENV=()
PANDOC_OPTS=""
FC_CACHE=0

# req 3: no -f → basic pandoc conversion without template
setup_default() {
  :
}

setup_report() {
  TEMPLATE="/templates/report/report_template.latex"
  PDF_ENGINE="latexmk"
  FC_CACHE=1
  PANDOC_OPTS="${PANDOC_OPTS} --pdf-engine-opt=-pdfxe --pdf-engine-opt=-interaction=nonstopmode --pdf-engine-opt=-halt-on-error"
  EXTRA_VOLUMES=(
    "--volume" "${SCRIPT_DIR}/template:/templates:ro"
    "--volume" "/usr/share/fonts:/usr/share/fonts:ro"
  )
}

setup_exam() {
  TEMPLATE="/templates/exam/exam_template.latex"
  PDF_ENGINE="latexmk"
  FC_CACHE=1
  PANDOC_OPTS="${PANDOC_OPTS} --pdf-engine-opt=-pdfxe --pdf-engine-opt=-interaction=nonstopmode --pdf-engine-opt=-halt-on-error"
  EXTRA_VOLUMES=(
    "--volume" "${SCRIPT_DIR}/template:/templates:ro"
    "--volume" "/usr/share/fonts:/usr/share/fonts:ro"
  )
}

setup_paper() {
  TEMPLATE="/templates/paper/paper_template.latex"
  EXTRA_VOLUMES=(
    "--volume" "${SCRIPT_DIR}/template:/templates:ro"
    "--volume" "/usr/share/texlive/texmf-dist:/root/texmf:ro"
  )
  EXTRA_ENV=(
    "--env" "TEXINPUTS=:/templates/paper:"
    "--env" "TEXMFHOME=/root/texmf"
  )
  [ -f "${INPUT_DIR}/bibliography.bib" ] && PANDOC_OPTS="${PANDOC_OPTS} --bibliography=/data/bibliography.bib --citeproc"
  [ -f "${INPUT_DIR}/bibliography.csl" ] && PANDOC_OPTS="${PANDOC_OPTS} --csl=/data/bibliography.csl"
}

run_pandoc() {
  local cmd="pandoc /data/${INPUT_FILE} -o ${OUTPUT_CONTAINER} --from markdown --syntax-highlighting idiomatic"
  [ -n "$TEMPLATE" ]    && cmd="${cmd} --template ${TEMPLATE}"
  [ -n "$PDF_ENGINE" ]  && cmd="${cmd} --pdf-engine=${PDF_ENGINE}"
  [ -n "$PANDOC_OPTS" ] && cmd="${cmd} ${PANDOC_OPTS}"
  [ "$FC_CACHE" = 1 ]   && cmd="fc-cache 2>/dev/null; ${cmd}"

  local out_vol=()
  [ "$INPUT_DIR" != "$OUTPUT_DIR" ] && out_vol=("--volume" "${OUTPUT_DIR}:/output")

  local fc_vol=()
  if [ "$FC_CACHE" = 1 ]; then
    docker volume create "$FONT_CACHE_VOL" > /dev/null 2>&1 || true
    fc_vol=("--volume" "${FONT_CACHE_VOL}:/var/cache/fontconfig")
  fi

  ensure_image

  docker run --rm \
    "${EXTRA_ENV[@]}" \
    --volume "${INPUT_DIR}:/data" \
    "${out_vol[@]}" \
    "${fc_vol[@]}" \
    "${EXTRA_VOLUMES[@]}" \
    --entrypoint sh \
    "$IMAGE" \
    -c "${cmd}"
}

# req 4: format dispatch — setup sets variables, run_pandoc executes
case "$FORMAT" in
  report) setup_report ;;
  exam)   setup_exam ;;
  paper)  setup_paper ;;
  "")     setup_default ;;
esac

run_pandoc
