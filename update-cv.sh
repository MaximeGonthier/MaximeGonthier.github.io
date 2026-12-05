#!/usr/bin/env bash
# Sync cv_no_submitted.pdf on the website with the CV project (~/CV by default).
#
# Usage: ./update-cv.sh [--push]
#   Rebuilds the CV if its sources changed, copies cv_no_submitted.pdf (the CV
#   without submitted papers) here and commits it if it differs.
#   With --push, also pushes the site to origin.
#   Set CV_DIR to point at a different CV project.
set -euo pipefail

SITE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CV_DIR="${CV_DIR:-$HOME/CV}"
NAME="cv_no_submitted.pdf"
SRC="$CV_DIR/$NAME"
DEST="$SITE_DIR/$NAME"

push=false
case "${1:-}" in
  --push) push=true ;;
  "") ;;
  *) echo "Usage: $0 [--push]" >&2; exit 2 ;;
esac

if ! make -C "$CV_DIR" >/dev/null; then
  echo "CV build failed, see the .log files in $CV_DIR" >&2
  exit 1
fi

# The CV Makefile already copies the PDF here after each build, so decide
# whether to commit from git, not by comparing the two files.
cmp -s "$SRC" "$DEST" || cp "$SRC" "$DEST"
if [ -z "$(git -C "$SITE_DIR" status --porcelain -- "$NAME")" ]; then
  echo "$NAME is already up to date."
else
  git -C "$SITE_DIR" add -- "$NAME"
  git -C "$SITE_DIR" commit -m "Update CV" -- "$NAME"
  echo "$NAME updated and committed."
fi

if $push; then
  git -C "$SITE_DIR" push
fi
