#!/bin/sh
# Gera os PDFs do CV a partir de cv/cv.html com o Chrome headless.
# Uso: ./cv/build.sh   (CHROME=/caminho/do/chrome para outro navegador)
set -e
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
SRC="file://$PWD/cv.html"

print() {
  "$CHROME" --headless --disable-gpu --no-pdf-header-footer --virtual-time-budget=10000 \
    --print-to-pdf="$1" "$SRC?lang=$2" 2>/dev/null
}

print "../docs/CV — Rafael Mastrangelli.pdf" pt
print "../docs/Resume — Rafael Mastrangelli.pdf" en
echo "PDFs gerados em docs/"
