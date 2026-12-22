#!/bin/sh
# Builds assets/Madalitso-Phiri-Resume.pdf from resume-src/resume.html with headless Chrome.
# Run from anywhere: sh resume-src/build.sh
# Loads the page straight from disk: going through a local HTTP server sometimes
# dropped a logo image before Chrome printed.
set -e
cd "$(dirname "$0")/.."
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 \
  --allow-file-access-from-files \
  --print-to-pdf="$PWD/assets/Madalitso-Phiri-Resume.pdf" \
  "file://$PWD/resume-src/resume.html" 2>/dev/null

echo "wrote assets/Madalitso-Phiri-Resume.pdf"
