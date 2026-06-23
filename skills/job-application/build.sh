#!/usr/bin/env bash
# Compile the cover letter inside an application folder to PDF.
# Usage: ./build.sh applications/YYYY-MM-DD_Company_Role
# Resume variants compile separately: cd resume/variants && tectonic <angle>.tex
set -e

APP_DIR="$1"
[[ -z "$APP_DIR" ]] && { echo "Usage: ./build.sh applications/YYYY-MM-DD_Company_Role"; exit 1; }
[[ ! -d "$APP_DIR" ]] && { echo "Error: '$APP_DIR' not found"; exit 1; }
COVER="$APP_DIR/cover-letter.tex"
[[ ! -f "$COVER" ]] && { echo "Error: no cover-letter.tex in '$APP_DIR'"; exit 1; }

echo "Compiling cover letter..."
(cd "$APP_DIR" && tectonic cover-letter.tex)
echo "Done: $APP_DIR/cover-letter.pdf"
